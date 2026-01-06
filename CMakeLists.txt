cmake_minimum_required(VERSION 3.21)

project(macesw_offline_data LANGUAGES NONE)

include(GNUInstallDirs)

set(macesw_offline_data_build_dir ${CMAKE_BINARY_DIR}/data)
set(macesw_offline_data_install_dir ${CMAKE_INSTALL_DATAROOTDIR}/MACE/data)
file(MAKE_DIRECTORY ${macesw_offline_data_build_dir})

set(macesw_offline_data_sh ${PROJECT_SOURCE_DIR}/macesw_offline_data.sh)
configure_file(${macesw_offline_data_sh} ${macesw_offline_data_build_dir} COPYONLY)
install(FILES ${macesw_offline_data_sh} DESTINATION ${macesw_offline_data_install_dir})

set(macesw_field_data_root ${PROJECT_SOURCE_DIR}/em_field_data.root)
configure_file(${macesw_field_data_root} ${macesw_offline_data_build_dir} COPYONLY)
install(FILES ${macesw_field_data_root} DESTINATION ${macesw_offline_data_install_dir})
