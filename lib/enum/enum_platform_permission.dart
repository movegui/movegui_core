enum PlatformPermission {
  // DASHBOARD
  viewPlatformDashboard,

  // USERS
  viewUsers,
  createUser,
  updateUser,
  deactivateUser,

  // ESTABLISHMENTS
  viewEstablishments,
  createEstablishment,
  updateEstablishment,
  deleteEstablishment,
  activateEstablishment,
  deactivateEstablishment,

  // GLOBAL SERVICE TYPES
  viewGlobalServiceTypes,
  createGlobalServiceType,
  updateGlobalServiceType,
  deleteGlobalServiceType,

  // ESTABLISHMENT SERVICES
  viewEstablishmentServices,
  manageEstablishmentServices,

  // PLATFORM STAFF
  viewPlatformEmployees,
  managePlatformEmployees,

  viewPlatformAdmins,
  managePlatformAdmins,

  viewPlatformDrivers,
  managePlatformDrivers,

  // ORDERS
  viewOrders,
  updateOrder,
  cancelOrder,

  // PAYMENTS
  viewPayments,
  refundPayment,

  // CUSTOMERS
  viewCustomers,
  updateCustomer,

  // REPORTS
  viewReports,
  exportReports,

  // SETTINGS
  viewPlatformSettings,
  managePlatformSettings,

  // SECURITY
  viewAuditLogs,
  managePlatformPermissions,
}
