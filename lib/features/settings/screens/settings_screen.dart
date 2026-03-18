import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SettingsProvider>().loadProfile();
    });
  }

  void _editField(String title, String currentValue, ValueChanged<String> onSave) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Editar $title'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: title),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              onSave(controller.text);
              Navigator.pop(context);
            },
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<SettingsProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading || provider.profile == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final profile = provider.profile!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.settings,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Profile header
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                        child: const Icon(
                          Icons.pets,
                          size: 40,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (profile.cnpj.isNotEmpty)
                        Text(
                          'CNPJ: ${profile.cnpj}',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Pet Shop Data Section
                _SectionHeader(title: AppStrings.petShopData),
                _SettingsTile(
                  icon: Icons.store,
                  title: AppStrings.name,
                  subtitle: profile.name,
                  onTap: () => _editField('Nome', profile.name, provider.updateName),
                ),
                _SettingsTile(
                  icon: Icons.location_on,
                  title: AppStrings.address,
                  subtitle: profile.address.isEmpty ? 'Nao informado' : profile.address,
                  onTap: () => _editField('Endereco', profile.address, provider.updateAddress),
                ),
                _SettingsTile(
                  icon: Icons.phone,
                  title: AppStrings.phone,
                  subtitle: profile.phone.isEmpty ? 'Nao informado' : profile.phone,
                  onTap: () => _editField('Telefone', profile.phone, provider.updatePhone),
                ),
                _SettingsTile(
                  icon: Icons.badge,
                  title: AppStrings.cnpj,
                  subtitle: profile.cnpj.isEmpty ? 'Nao informado' : profile.cnpj,
                  onTap: () => _editField('CNPJ', profile.cnpj, provider.updateCnpj),
                ),
                const SizedBox(height: 16),

                // Preferences Section
                _SectionHeader(title: AppStrings.preferences),
                _SettingsTile(
                  icon: Icons.attach_money,
                  title: AppStrings.defaultCurrency,
                  subtitle: profile.currency,
                ),
                _SettingsTile(
                  icon: Icons.calendar_today,
                  title: AppStrings.fiscalDay,
                  subtitle: 'Dia ${profile.fiscalDay}',
                  onTap: () {
                    _editField(
                      'Dia fiscal',
                      profile.fiscalDay.toString(),
                      (value) {
                        final day = int.tryParse(value);
                        if (day != null && day >= 1 && day <= 28) {
                          provider.updateFiscalDay(day);
                        }
                      },
                    );
                  },
                ),
                SwitchListTile(
                  title: const Text(AppStrings.notifications),
                  subtitle: Text(
                    profile.notificationsEnabled ? 'Ativadas' : 'Desativadas',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  secondary: Icon(
                    Icons.notifications,
                    color: AppColors.primary,
                  ),
                  value: profile.notificationsEnabled,
                  onChanged: (_) => provider.toggleNotifications(),
                  activeThumbColor: AppColors.primary,
                ),
                SwitchListTile(
                  title: const Text('Tema Escuro'),
                  subtitle: Text(
                    profile.darkTheme ? 'Ativado' : 'Desativado',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  secondary: Icon(
                    Icons.dark_mode,
                    color: AppColors.primary,
                  ),
                  value: profile.darkTheme,
                  onChanged: (_) => provider.toggleTheme(),
                  activeThumbColor: AppColors.primary,
                ),
                const SizedBox(height: 16),

                // Account Section
                _SectionHeader(title: AppStrings.account),
                _SettingsTile(
                  icon: Icons.lock,
                  title: AppStrings.changePassword,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Funcionalidade em breve')),
                    );
                  },
                ),
                _SettingsTile(
                  icon: Icons.upload,
                  title: AppStrings.exportData,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Funcionalidade em breve')),
                    );
                  },
                ),
                _SettingsTile(
                  icon: Icons.download,
                  title: AppStrings.importData,
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Funcionalidade em breve')),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Danger zone
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Funcionalidade em breve')),
                      );
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text(AppStrings.logout),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.textSecondary,
                      side: const BorderSide(color: AppColors.divider),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Excluir conta?'),
                          content: const Text(
                            'Todos os dados serao perdidos permanentemente.',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text(AppStrings.cancel),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.expense,
                              ),
                              child: const Text(AppStrings.delete),
                            ),
                          ],
                        ),
                      );
                    },
                    icon: const Icon(Icons.delete_forever),
                    label: const Text(AppStrings.deleteAccount),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.expense,
                      side: const BorderSide(color: AppColors.expense),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: AppColors.textSecondary,
          fontWeight: FontWeight.w600,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title),
      subtitle: subtitle != null
          ? Text(subtitle!, style: TextStyle(color: AppColors.textSecondary))
          : null,
      trailing: onTap != null
          ? const Icon(Icons.chevron_right, color: AppColors.disabled)
          : null,
      onTap: onTap,
    );
  }
}
