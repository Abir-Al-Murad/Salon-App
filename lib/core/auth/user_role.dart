/// Roles understood by the Flutter client.
///
/// The APIs currently return ADMIN, MANAGER, or CUTTER for staff. ADMIN maps
/// to owner, CUTTER maps to staff, and customer is reserved for customer auth.
enum UserRole {
  customer,
  staff,
  manager,
  owner;

  static UserRole? fromApi(String? value) {
    switch (value?.trim().toUpperCase()) {
      case 'CUSTOMER':
        return UserRole.customer;
      case 'STAFF':
      case 'CUTTER':
        return UserRole.staff;
      case 'MANAGER':
        return UserRole.manager;
      case 'OWNER':
      case 'ADMIN':
        return UserRole.owner;
      default:
        return null;
    }
  }

  String get storageValue => name;
}

enum AppPermission {
  viewOwnBookings,
  manageQueue,
  manageSalon,
  manageStaff,
  viewFinance,
}

extension UserRolePermissions on UserRole {
  Set<AppPermission> get permissions => switch (this) {
    UserRole.customer => {AppPermission.viewOwnBookings},
    UserRole.staff => {AppPermission.manageQueue},
    UserRole.manager => {
      AppPermission.manageQueue,
      AppPermission.manageSalon,
      AppPermission.manageStaff,
      AppPermission.viewFinance,
    },
    UserRole.owner => AppPermission.values.toSet(),
  };

  bool can(AppPermission permission) => permissions.contains(permission);
}
