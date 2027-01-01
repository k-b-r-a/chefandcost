// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get unit_fluid_ounces => 'Onzas l?quidas (EE. UU.)';

  @override
  String get ingredient_deleted_label => 'Eliminado';

  @override
  String get home_title => 'Inicio';

  @override
  String get home_greeting_morning => 'Buenos días, Chef';

  @override
  String get home_greeting_afternoon => 'Buenas tardes, Chef';

  @override
  String get home_greeting_evening => 'Buenas noches, Chef';

  @override
  String get home_quick_actions => 'Acciones Rápidas';

  @override
  String get home_recent_recipes => 'Recetas Recientes';

  @override
  String get home_view_all => 'Ver todas';

  @override
  String get home_active_timers => 'Temporizadores Activos';

  @override
  String get home_kitchen_tools => 'Herramientas de Cocina';

  @override
  String get home_stats_recipes => 'Recetas';

  @override
  String get home_stats_ingredients => 'Ingredientes';

  @override
  String get home_stats_avg_margin => 'Margen Promedio';

  @override
  String get recipes_title => 'Recetas';

  @override
  String get new_recipe_title => 'Nueva Receta';

  @override
  String get recipe_title => 'Receta';

  @override
  String get ingredients_title => 'Ingredientes';

  @override
  String get units_title => 'Unidades';

  @override
  String get recipe_name => 'Nombre de la Receta';

  @override
  String get recipe_description => 'Descripción';

  @override
  String get recipe_description_hint => 'Breve descripción de la receta...';

  @override
  String get recipe_yield => 'Rendimiento';

  @override
  String get recipe_yield_name => 'Unidad (ej. galletas)';

  @override
  String get target_profit_margin => 'Margen de Ganancia (%)';

  @override
  String get target_price_portion => 'Precio por Porción';

  @override
  String get fixed_overhead => 'Gastos Fijos';

  @override
  String get total_cost => 'Costo Total';

  @override
  String get profit_per_recipe => 'Ganancia por Receta';

  @override
  String get ingredient_name => 'Nombre del Ingrediente';

  @override
  String get ingredient_cost => 'Costo';

  @override
  String get ingredient_quantity => 'Cantidad';

  @override
  String get unit_grams => 'Gramos';

  @override
  String get unit_kilograms => 'Kilogramos';

  @override
  String get unit_milliliters => 'Mililitros';

  @override
  String get unit_liters => 'Litros';

  @override
  String get unit_pieces => 'Piezas';

  @override
  String get unit_spoonfuls => 'Cucharadas';

  @override
  String get unit_tablespoons => 'Cucharadas';

  @override
  String get unit_teaspoons => 'Cucharaditas';

  @override
  String get unit_cups => 'Tazas';

  @override
  String get unit_ounces => 'Onzas';

  @override
  String get unit_pounds => 'Libras';

  @override
  String get unit_pints => 'Pintas';

  @override
  String get unit_quarts => 'Cuartos';

  @override
  String get unit_gallons => 'Galones';

  @override
  String get step_instruction => 'Instrucción';

  @override
  String get step_instruction_hint => 'Describe el paso...';

  @override
  String get save_button => 'Guardar';

  @override
  String get add_button => 'Agregar';

  @override
  String get edit_button => 'Editar';

  @override
  String get delete_button => 'Eliminar';

  @override
  String get duplicate_button => 'Duplicar';

  @override
  String get delete_recipe_title => 'Eliminar Receta';

  @override
  String get delete_recipe_message =>
      '¿Estás seguro de que deseas eliminar esta receta? Esta acción no se puede deshacer.';

  @override
  String get discard_button => 'Descartar';

  @override
  String get cancel_button => 'Cancelar';

  @override
  String get unsaved_changes_title => 'Cambios sin guardar';

  @override
  String get unsaved_changes_body =>
      '¿Quieres guardar o descartar esta receta?';

  @override
  String get new_ingredient_button => 'Nuevo Ingrediente';

  @override
  String get config_button => 'Configuración';

  @override
  String get recipe_steps => 'Pasos';

  @override
  String get tools_title => 'Herramientas';

  @override
  String get no_steps => 'Aún no hay pasos añadidos.';

  @override
  String get est_revenue => 'Ingresos Est.';

  @override
  String get financial_targets => 'Objetivos Financieros';

  @override
  String get financial_margin => 'Margen Total';

  @override
  String get financial_price => 'Precio por Porción';

  @override
  String get no_ingredients => 'Aún no hay ingredientes.';

  @override
  String get unit_portions => 'Porciones';

  @override
  String get cost_per_portion => 'Costo por Porción';

  @override
  String get profit_per_portion => 'Ganancia por Porción';

  @override
  String get total_profit => 'Ganancia Total';

  @override
  String get total_sale => 'Venta Total';

  @override
  String get sale_per_portion => 'Venta por Porción';

  @override
  String get validation_required => 'Requerido';

  @override
  String get profit_margin_helper =>
      'Ingrese números enteros (ej. 35 para 35%)';

  @override
  String get assign_ingredients_tooltip => 'Asignar ingredientes a este paso';

  @override
  String get select_ingredient_recipe_title => 'Seleccionar Ingrediente';

  @override
  String assign_to_step_title(int number) {
    return 'Asignar al Paso $number';
  }

  @override
  String get mention_ingredient_title => 'Mencionar Ingrediente';

  @override
  String get add_ingredients_first_error =>
      'Agrega ingredientes a la receta primero';

  @override
  String get assign_step_ingredients_first_error =>
      'Asigna ingredientes al paso en la cabecera (+)';

  @override
  String get done_button => 'Hecho';

  @override
  String get add_ingredient_title => 'Agregar Ingrediente';

  @override
  String get edit_ingredient_title => 'Editar Ingrediente';

  @override
  String get select_unit => 'Seleccionar Unidad';

  @override
  String ingredient_price_per_quantity(
    String price,
    String quantity,
    String unit,
  ) {
    return '$price por cada $quantity $unit';
  }

  @override
  String get search_hint => 'Buscar...';

  @override
  String get search_ingredients_hint => 'Buscar ingredientes...';

  @override
  String get no_ingredients_found => 'Ingredientes no encontrados';

  @override
  String get no_recipes_found => 'No se encontraron recetas.';

  @override
  String get no_recipes_in_space =>
      'Todavía no hay recetas asignadas a este espacio. Pulsa + para crear una o edita una receta existente para añadirla aquí.';

  @override
  String get related_ingredients => 'Relacionados';

  @override
  String get no_similar_ingredients => 'No hay ingredientes similares';

  @override
  String get merge_button => 'Combinar';

  @override
  String get compare_button => 'Comparar';

  @override
  String get merge_confirm_title => '¿Combinar Ingredientes?';

  @override
  String merge_confirm_message(String oldName, String newName) {
    return 'Esto reemplazará todas las referencias a $oldName con $newName in tus recetas. Esta acción no se puede deshacer.';
  }

  @override
  String get price_comparison => 'Comparación de Precios';

  @override
  String get error_select_unit => 'Por favor selecciona una unidad';

  @override
  String error_prefix(String error) {
    return 'Error: $error';
  }

  @override
  String get short_cost => 'COSTO';

  @override
  String get short_profit => 'GANANCIA';

  @override
  String get short_price_portion => 'P/PORCIÓN';

  @override
  String get per_unit => 'por';

  @override
  String get error_text => 'Error';

  @override
  String get scale_recipe_tooltip => 'Escalar receta (vista temporal)';

  @override
  String get temporary_view_title => 'Vista Temporal';

  @override
  String temporary_view_banner(String multiplier) {
    return 'Esta es una vista temporal escalada por ${multiplier}x. Los cambios no se guardarán.';
  }

  @override
  String get scale_button => 'Escalar';

  @override
  String get rule_of_three_title => 'Regla de Tres';

  @override
  String get rule_of_three_desc =>
      'Calcula proporciones fácilmente para cantidades de ingredientes y rendimientos.';

  @override
  String get rule_of_three_if => 'Si';

  @override
  String get rule_of_three_corresponds => 'corresponde a';

  @override
  String get rule_of_three_then => 'Entonces';

  @override
  String get rule_of_three_will_be => 'será';

  @override
  String get rule_of_three_result => 'Resultado';

  @override
  String get rule_of_three_clear => 'Limpiar';

  @override
  String get rule_of_three_example =>
      'Ejemplo: Si 100g de harina rinden 10 porciones, entonces para rendir 25 porciones necesitas 250g de harina.';

  @override
  String get unit_converter_title => 'Conversor de Unidades';

  @override
  String get unit_converter_desc =>
      'Convierte unidades de cocina para masa, volumen y cantidades fácilmente.';

  @override
  String get unit_converter_category => 'Categoría';

  @override
  String get unit_converter_from => 'Desde';

  @override
  String get unit_converter_to => 'Hacia';

  @override
  String get unit_converter_value => 'Valor';

  @override
  String get unit_converter_result => 'Resultado';

  @override
  String get unit_category_mass => 'Peso / Masa';

  @override
  String get unit_category_volume => 'Volumen';

  @override
  String get unit_category_count => 'Cantidad / Unidades';

  @override
  String get settings_general => 'Configuración General';

  @override
  String get settings_reset_db => 'Restablecer Base de Datos';

  @override
  String get settings_reset_db_desc =>
      'Elimina todas las recetas e ingredientes. No se puede deshacer.';

  @override
  String get settings_reset_db_confirm => '¿Restablecer Base de Datos?';

  @override
  String get settings_reset_db_warning =>
      '¿Estás seguro de que quieres eliminar todas las recetas, ingredientes y pasos? Esta acción es permanente.';

  @override
  String get settings_reset_db_success =>
      'Base de datos restablecida correctamente.';

  @override
  String get settings_theme_title => 'Tema y Estilo';

  @override
  String get settings_theme_mode => 'Modo de Tema';

  @override
  String get settings_theme_color => 'Color de Acento';

  @override
  String get settings_theme_system => 'Sistema';

  @override
  String get settings_theme_light => 'Claro';

  @override
  String get settings_theme_dark => 'Oscuro';

  @override
  String get settings_locale_title => 'Localización y Formato';

  @override
  String get settings_locale_lang => 'Idioma';

  @override
  String get settings_locale_es => 'Español';

  @override
  String get settings_locale_en => 'Inglés';

  @override
  String get settings_format_decimals => 'Decimales';

  @override
  String get settings_about => 'Acerca de';

  @override
  String get settings_version => 'Versión';

  @override
  String get settings_font_size => 'Tamaño de Fuente';

  @override
  String get settings_font_size_small => 'Pequeño';

  @override
  String get settings_font_size_medium => 'Mediano';

  @override
  String get settings_font_size_large => 'Grande';

  @override
  String get settings_font_size_xlarge => 'Muy Grande';

  @override
  String get settings_styles_title => 'Estilos';

  @override
  String get settings_about_app_title => 'Acerca de la Aplicación';

  @override
  String get settings_haptic_feedback => 'Respuesta Háptica';

  @override
  String get settings_haptic_feedback_desc =>
      'Activa vibraciones del sistema al interactuar con botones';

  @override
  String get settings_styles_m3 => 'Usar Material 3';

  @override
  String get settings_styles_m3_desc =>
      'Activa el diseño y componentes modernos de Material 3';

  @override
  String get settings_styles_icon_style => 'Estilo de Iconos';

  @override
  String get settings_styles_icon_style_outlined => 'Contorno';

  @override
  String get settings_styles_icon_style_rounded => 'Redondeado';

  @override
  String get settings_styles_icon_style_sharp => 'Afilado';

  @override
  String get settings_styles_number_colors => 'Colorear Números';

  @override
  String get settings_styles_number_colors_desc =>
      'Usa colores semánticos para métricas financieras';

  @override
  String get settings_styles_animations => 'Animaciones';

  @override
  String get settings_styles_animations_desc =>
      'Activa transiciones de pantalla y microanimaciones';

  @override
  String get settings_styles_scroll => 'Física de Desplazamiento';

  @override
  String get settings_styles_scroll_default => 'Por Defecto';

  @override
  String get settings_styles_scroll_simple => 'Simple (Limitado)';

  @override
  String get settings_styles_scroll_stretch => 'Estirar';

  @override
  String get settings_styles_scroll_bounce => 'Rebotar';

  @override
  String get settings_styles_left_hand => 'Modo Zurdo';

  @override
  String get settings_styles_left_hand_desc =>
      'Refleja controles para un uso más fácil con la mano izquierda';

  @override
  String get settings_styles_high_contrast => 'Texto de Alto Contraste';

  @override
  String get settings_styles_high_contrast_desc =>
      'Fuerza texto negro/blanco puro para legibilidad';

  @override
  String get settings_styles_font => 'Familia de Fuente';

  @override
  String get settings_styles_font_system => 'Predeterminada';

  @override
  String get settings_styles_font_sans => 'Metropolis';

  @override
  String get settings_styles_font_serif => 'Nunito';

  @override
  String get settings_styles_font_mono => 'Inconsolata Monospace';

  @override
  String get settings_styles_font_amatic => 'Amatic SC';

  @override
  String get settings_styles_font_butler => 'Butler';

  @override
  String get settings_styles_font_caveat => 'Caveat';

  @override
  String get settings_styles_show_nav_labels =>
      'Mostrar Etiquetas de Navegación';

  @override
  String get settings_styles_show_nav_labels_desc =>
      'Muestra las etiquetas de texto debajo de los iconos de navegación';

  @override
  String get settings_styles_navbar_size => 'Tamaño de Barra de Navegación';

  @override
  String get settings_styles_navbar_size_desc =>
      'Ajusta la altura y la escala de los iconos de la barra de navegación';

  @override
  String get settings_styles_navbar_size_compact => 'Compacto';

  @override
  String get settings_styles_navbar_size_normal => 'Normal';

  @override
  String get settings_styles_navbar_size_large => 'Grande';

  @override
  String get settings_format_mass_unit => 'Unidad de Masa Predeterminada';

  @override
  String get settings_format_volume_unit => 'Unidad de Volumen Predeterminada';

  @override
  String get settings_format_decimals_1 => '1 decimal';

  @override
  String get settings_format_decimals_2 => '2 decimales';

  @override
  String get settings_format_decimals_3 => '3 decimales';

  @override
  String get settings_format_decimals_4 => '4 decimales';

  @override
  String get settings_format_mass_g => 'Gramos (g)';

  @override
  String get settings_format_mass_kg => 'Kilogramos (kg)';

  @override
  String get settings_format_mass_oz => 'Onzas (oz)';

  @override
  String get settings_format_mass_lb => 'Libras (lb)';

  @override
  String get settings_format_volume_ml => 'Mililitros (ml)';

  @override
  String get settings_format_volume_l => 'Litros (l)';

  @override
  String get settings_format_volume_fl_oz => 'Onzas líquidas (fl oz)';

  @override
  String get settings_format_volume_cup => 'Tazas (cup)';

  @override
  String get settings_format_volume_pt => 'Pintas (pt)';

  @override
  String get settings_format_volume_qt => 'Cuartos (qt)';

  @override
  String get settings_format_volume_gal => 'Galones (gal)';

  @override
  String get settings_format_currency => 'Símbolo de Moneda';

  @override
  String get cloud_sync_title => 'Sincronización en la Nube';

  @override
  String get cloud_sync_desc =>
      'Realiza copias de seguridad y restaura tus recetas e ingredientes de forma segura usando tu cuenta de Google Drive.';

  @override
  String get cloud_sync_connected => 'Conectado a Google Drive';

  @override
  String get cloud_sync_disconnected => 'Desconectado';

  @override
  String get cloud_sync_connect_btn => 'Iniciar sesión con Google';

  @override
  String get cloud_sync_disconnect_btn => 'Cerrar sesión';

  @override
  String get cloud_sync_backup_btn => 'Respaldar ahora';

  @override
  String get cloud_sync_backups_header => 'Historial de Copias';

  @override
  String get cloud_sync_no_backups => 'No hay copias de seguridad.';

  @override
  String get cloud_sync_backup_confirm_title => 'Crear Copia de Seguridad';

  @override
  String get cloud_sync_backup_confirm_desc =>
      'Se subirá una copia de seguridad de tu base de datos actual a Google Drive.';

  @override
  String get cloud_sync_restore_confirm_title => 'Restaurar Copia de Seguridad';

  @override
  String get cloud_sync_restore_confirm_desc =>
      'Se sobrescribirán todas las recetas, pasos e ingredientes con la copia de seguridad seleccionada. Esta acción no se puede deshacer.';

  @override
  String get cloud_sync_delete_confirm_title => 'Eliminar Copia de Seguridad';

  @override
  String get cloud_sync_delete_confirm_desc =>
      '¿Estás seguro de que deseas eliminar permanentemente esta copia de seguridad de Google Drive?';

  @override
  String get cloud_sync_sandbox_badge => 'Copia Local';

  @override
  String get cloud_sync_sandbox_desc =>
      'Las copias se guardan en un directorio local del dispositivo.';

  @override
  String get cloud_sync_sync_btn => 'Sincronización Bidireccional';

  @override
  String get cloud_sync_sync_confirm_title => 'Sincronización Bidireccional';

  @override
  String get cloud_sync_sync_confirm_desc =>
      'Esto combinará tus recetas e ingredientes locales con la copia en la nube. Los conflictos se resuelven dando prioridad a la última edición según su fecha de modificación. No se borrarán registros locales ni ediciones más recientes.';

  @override
  String get cloud_sync_sync_with_backup_confirm_desc =>
      'Esto combinará tus recetas e ingredientes locales con esta copia de seguridad. Los conflictos se resuelven dando prioridad a la última edición según su fecha de modificación. No se borrarán registros locales ni ediciones más recientes.';

  @override
  String get cloud_sync_merge_tooltip => 'Combinar con base de datos local';

  @override
  String get timers_title => 'Temporizadores de Cocina';

  @override
  String get timers_desc =>
      'Ejecuta múltiples temporizadores de cocina y horneado simultáneamente en segundo plano.';

  @override
  String get timers_add_title => 'Nuevo Temporizador';

  @override
  String get timers_timer_name => 'Nombre del Temporizador';

  @override
  String get timers_duration => 'Duración';

  @override
  String get timers_no_timers => 'Sin temporizadores activos.';

  @override
  String get timers_no_timers_desc =>
      '¡Crea un nuevo temporizador para comenzar a cocinar!';

  @override
  String get timers_finished => '¡Temporizador Finalizado!';

  @override
  String get filter_all => 'Todos';

  @override
  String get filter_solids => 'Secos';

  @override
  String get filter_liquids => 'Líquidos';

  @override
  String get filter_pieces => 'Piezas';

  @override
  String get filter_tooltip => 'Filtrar ingredientes';

  @override
  String get sort_by => 'Ordenar:';

  @override
  String get sort_default => 'Por defecto';

  @override
  String get sort_type => 'Tipo (Sólidos / Líquidos / Piezas)';

  @override
  String get sort_alphabetical => 'Alfabético';

  @override
  String get sort_solids => 'Sólidos';

  @override
  String get sort_liquids => 'Líquidos';

  @override
  String get sort_pieces => 'Piezas';

  @override
  String get staged_ingredients_title => '¿Guardar ingredientes seleccionados?';

  @override
  String get staged_ingredients_body =>
      'Tienes ingredientes seleccionados. ¿Deseas agregarlos a la receta o descartar los cambios?';

  @override
  String add_custom_ingredient(String name) {
    return 'Agregar \'$name\'';
  }

  @override
  String get total_weight => 'Peso Total';

  @override
  String get total_volume => 'Volumen Total';

  @override
  String get scale_by_ingredient => 'Escalar por Ingrediente';

  @override
  String get scale_by_ingredient_desc =>
      'Ajustar cantidades de la receta según la cantidad objetivo de un ingrediente';

  @override
  String get target_quantity => 'Cantidad Objetivo';

  @override
  String get current_quantity => 'Cantidad Actual';

  @override
  String scale_factor_label(String factor) {
    return 'Factor de Escala: ${factor}x';
  }

  @override
  String get scale_preview_button => 'Vista Previa';

  @override
  String get select_ingredient => 'Seleccionar Ingrediente';

  @override
  String scale_temporary_title(String multiplier) {
    return 'Vista Escalada Temporal (${multiplier}x)';
  }

  @override
  String get scale_temporary_notice =>
      'Este escalado es temporal y no modifica la receta real en la base de datos.';

  @override
  String get scale_revert_button => 'Restablecer Original';

  @override
  String get scale_save_as_real_button => 'Guardar como Receta Real';

  @override
  String get scale_reverted_toast =>
      'Receta restablecida a las cantidades originales';

  @override
  String get scale_saved_toast =>
      'Cantidades escaladas guardadas en la receta real';

  @override
  String get brand_home_tooltip => 'Chef&Cost - Inicio';

  @override
  String get back_to_home_tooltip => 'Volver al Inicio';

  @override
  String get back_button => 'Volver';

  @override
  String get close_button => 'Cerrar';

  @override
  String get apply_button => 'Aplicar';

  @override
  String get save_changes_button => 'Guardar Cambios';

  @override
  String get view_button => 'Ver';

  @override
  String get sign_in_button => 'Iniciar Sesión';

  @override
  String get toggle_theme_tooltip => 'Cambiar tema';

  @override
  String get search_recipes_hint => 'Buscar recetas...';

  @override
  String sample_data_loaded_snackbar(int recipes, int ingredients) {
    return 'Datos de ejemplo cargados: $recipes recetas y $ingredients ingredientes';
  }

  @override
  String get load_sample_data => 'Cargar datos de ejemplo';

  @override
  String get timer_finished_banner => '¡Temporizador finalizado!';

  @override
  String timer_finished_at(String time) {
    return 'Terminado a las $time';
  }

  @override
  String get delete_ingredient_title => '¿Eliminar ingrediente?';

  @override
  String delete_ingredient_confirm(String name) {
    return '¿Estás seguro de que deseas eliminar \"$name\" de la base de datos?';
  }

  @override
  String get unsaved_changes_ingredient_body =>
      '¿Deseas guardar los cambios del ingrediente o descartarlos?';

  @override
  String get recipe_editor_add_ingredients_to_scale =>
      'Agregue ingredientes a la receta para escalar';

  @override
  String get recipe_editor_please_enter_name =>
      'Por favor, ingrese el nombre de la receta';

  @override
  String get recipe_duplicated_success => 'Receta duplicada con éxito';

  @override
  String get apply_to_recipe_button => 'Aplicar a la Receta';

  @override
  String recipe_duplicate_name(String name, String copyLabel) {
    return '$name ($copyLabel)';
  }

  @override
  String get financial_summary_title => 'Resumen Financiero';

  @override
  String get financial_costs_section => 'Costos';

  @override
  String get financial_margin_pricing_section => 'Margen y Precios';

  @override
  String get financial_results_section => 'Resultados';

  @override
  String get financial_total_revenue => 'Ingreso bruto total';

  @override
  String get recipe_stats_section => 'Datos de Receta';

  @override
  String get hide_financial_summary => 'Ocultar Resumen Financiero';

  @override
  String get show_financial_summary => 'Mostrar Resumen Financiero';

  @override
  String get recipe_editor_live => 'En vivo';

  @override
  String get recipe_editor_other_category => 'Otros';

  @override
  String get recipe_timers_section => 'Temporizadores de la Receta';

  @override
  String get recipe_timer_single => 'Temporizador';

  @override
  String get recipe_timers_title => 'Temporizadores';

  @override
  String get recipe_timer_add_badge => '+ Temporizador';

  @override
  String get start_timer_tooltip => 'Iniciar temporizador';

  @override
  String timer_started_snackbar(String name, String duration) {
    return 'Temporizador iniciado: $name ($duration)';
  }

  @override
  String get recipe_timer_edit_title => 'Editar Temporizador';

  @override
  String get recipe_timer_add_title => 'Agregar Temporizador';

  @override
  String get recipe_timer_name_label => 'Nombre del temporizador';

  @override
  String get recipe_timer_name_hint => 'ej. Hervir Pasta, Hornear';

  @override
  String get add_timer_preset_button => 'Guardar Temporizador';

  @override
  String get edit_ingredient_action => 'Editar ingrediente';

  @override
  String get edit_ingredient_action_desc =>
      'Modificar nombre, costo, cantidad o unidad en la base de datos';

  @override
  String get merge_ingredient_action => 'Combinar / Fusionar ingrediente';

  @override
  String get merge_ingredient_action_desc =>
      'Sumar cantidad a otro ingrediente de esta receta';

  @override
  String get delete_ingredient_action => 'Eliminar ingrediente';

  @override
  String get delete_ingredient_action_desc =>
      'Quitar ingrediente de esta receta';

  @override
  String get merge_ingredient_title => 'Combinar Ingrediente';

  @override
  String merge_ingredient_into_prompt(String name) {
    return 'Combinar \"$name\" en:';
  }

  @override
  String get compare_merged_success => 'Ingredientes combinados con éxito';

  @override
  String get compare_no_units_error => 'ERROR: No hay unidades cargadas.';

  @override
  String compare_more_costly(String amount) {
    return '+$amount MÁS COSTOSO';
  }

  @override
  String compare_less_costly(String amount) {
    return '-$amount MÁS ECONÓMICO';
  }

  @override
  String get compare_loading => 'Cargando datos de comparación...';

  @override
  String get timers_running => 'En marcha';

  @override
  String get timers_paused => 'Pausado';

  @override
  String get timers_stop_alarm => 'DETENER ALARMA';

  @override
  String get timers_reset => 'Reiniciar';

  @override
  String get timers_pause => 'Pausar';

  @override
  String get timers_start => 'Iniciar';

  @override
  String get timers_start_timer => 'Iniciar Temporizador';

  @override
  String get timers_edit_title => 'Editar Temporizador';

  @override
  String get timers_hint => 'ej. Hervir Papas';

  @override
  String get timers_min => 'Min';

  @override
  String get timers_sec => 'Seg';

  @override
  String timers_add_minutes(int minutes) {
    return '+${minutes}m';
  }

  @override
  String get rule_of_three_error_zero => 'El valor inicial no puede ser cero';

  @override
  String rule_of_three_explanation(
    String a,
    String b,
    String c,
    String result,
  ) {
    return 'Si $a equivale a $b, entonces $c equivale a $result.';
  }

  @override
  String get cloud_sync_sync_target => 'Destino de Sincronización';

  @override
  String get cloud_sync_target_firestore => 'Firestore';

  @override
  String get cloud_sync_target_drive => 'Google Drive';

  @override
  String get cloud_sync_target_local => 'Directorio Local';

  @override
  String get cloud_sync_desc_web =>
      'En la Web, la sincronización se realiza mediante Cloud Firestore para sincronizar datos en tiempo real entre tu navegador y la aplicación móvil. Los respaldos en archivo de Google Drive están disponibles en dispositivos móviles y de escritorio.';

  @override
  String get cloud_sync_desc_firestore =>
      'Sincronización multiplataforma (Web y Móvil) en tiempo real mediante Cloud Firestore.';

  @override
  String get cloud_sync_desc_local =>
      'El modo Directorio Local guarda tus respaldos en el almacenamiento local del dispositivo. No requiere conexión a Internet ni una cuenta de Google.';

  @override
  String get cloud_sync_switch_account => 'Cambiar cuenta';

  @override
  String get cloud_sync_sync_now => 'Sincronizar ahora';

  @override
  String get cloud_sync_save_copy_dialog_title =>
      'Seleccionar carpeta para guardar la copia';

  @override
  String get cloud_sync_save_copy_tooltip => 'Guardar copia en...';

  @override
  String get cloud_sync_restore_tooltip => 'Restaurar';

  @override
  String get cloud_sync_delete_tooltip => 'Eliminar';

  @override
  String get cloud_sync_connect_account_title => 'Conecta tu cuenta';

  @override
  String get cloud_sync_connect_account_subtitle =>
      'Sincroniza tus recetas automáticamente entre Web y Móvil';

  @override
  String get cloud_sync_continue_google => 'Continuar con Google';

  @override
  String get cloud_sync_or_email => 'o con correo electrónico';

  @override
  String get cloud_sync_create_account => 'Crear Cuenta';

  @override
  String get cloud_sync_email_label => 'Correo electrónico';

  @override
  String get cloud_sync_email_hint => 'ejemplo@correo.com';

  @override
  String get cloud_sync_password_label => 'Contraseña';

  @override
  String get cloud_sync_password_hint => 'Mínimo 6 caracteres';

  @override
  String get cloud_sync_forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get cloud_sync_connected_to_firestore => 'Conectado a Firestore';

  @override
  String get cloud_sync_authenticated_user => 'Usuario autenticado';

  @override
  String get cloud_sync_sign_out_confirm_title => 'Cerrar sesión';

  @override
  String get cloud_sync_sign_out_confirm_message =>
      '¿Estás seguro de que deseas cerrar sesión de Firestore?';

  @override
  String get cloud_sync_error_invalid_email =>
      'Por favor, introduce un correo electrónico válido.';

  @override
  String get cloud_sync_error_short_password =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get cloud_sync_reset_email_sent =>
      '¡Enlace enviado! Revisa tu correo electrónico para restablecer tu contraseña.';

  @override
  String get cloud_sync_connected_account => 'Cuenta conectada';

  @override
  String get settings_category_data_subtitle => 'Gestión de datos de la app';

  @override
  String get settings_category_backup_subtitle =>
      'Respaldar y restaurar en Google Drive';

  @override
  String get settings_category_themes_subtitle =>
      'Temas, colores y tamaño de letra';

  @override
  String get settings_category_locale_subtitle => 'Idioma y formato numérico';

  @override
  String get settings_category_info_subtitle => 'Versión e información';

  @override
  String get settings_sample_data_dialog_message =>
      '¿Deseas añadir las recetas de ejemplo a las existentes o reemplazar todo el contenido actual de la base de datos?';

  @override
  String get settings_sample_data_add_button => 'Añadir a los actuales';

  @override
  String get settings_sample_data_replace_button => 'Reemplazar todo';

  @override
  String settings_sample_data_replaced_snackbar(int recipes, int ingredients) {
    return 'Base de datos reemplazada con datos de ejemplo ($recipes recetas, $ingredients ingredientes)';
  }

  @override
  String get settings_sample_data_subtitle =>
      'Carga ingredientes y recetas de prueba para evaluar la app';

  @override
  String get settings_brand_theme_adapt_notice =>
      'El icono y la marca se adaptan al tema seleccionado';

  @override
  String scale_multiplier_button(String multiplier) {
    return 'x$multiplier';
  }

  @override
  String get scale_custom_multiplier_hint => 'ej. 1.5';

  @override
  String get scale_custom_multiplier_chip => 'Personalizado...';

  @override
  String get scale_custom_multiplier_title => 'Multiplicador personalizado';

  @override
  String get scale_custom_multiplier_label => 'Multiplicador (ej. 1.5, 4)';

  @override
  String get scale_custom_multiplier_tooltip =>
      'Escalar por un multiplicador personalizado';

  @override
  String get scale_batch_chip => 'Tandas...';

  @override
  String get scale_batch_title => 'Escalar por tanda de porciones';

  @override
  String get scale_batch_count_label => 'Cantidad de tandas';

  @override
  String get scale_batch_portions_label => 'Porciones por tanda';

  @override
  String get scale_batch_tooltip => 'Escalar por tandas de porciones';

  @override
  String get reorder_ingredient_tooltip => 'Reordenar ingrediente';

  @override
  String get reorder_mode_label => 'Reordenar';

  @override
  String scaled_recipe_name(String name, String multiplier) {
    return '$name (x$multiplier)';
  }

  @override
  String get merge_no_other_ingredients =>
      'No hay otros ingredientes en esta receta para combinar.';

  @override
  String get merge_no_other_database_ingredients =>
      'No hay otros ingredientes en la base de datos para combinar.';

  @override
  String get merge_ingredient_action_db_desc =>
      'Fusionar con otro ingrediente en la base de datos';

  @override
  String get delete_ingredient_permanent_desc =>
      'Eliminar permanentemente de la base de datos';

  @override
  String ingredient_deleted_snackbar(String name) {
    return 'Ingrediente \"$name\" eliminado.';
  }

  @override
  String get no_timers_in_recipe =>
      'No hay temporizadores agregados a esta receta.';

  @override
  String get recipe_timer_min => 'Min';

  @override
  String get recipe_timer_sec => 'Seg';

  @override
  String get gain_per_portion => 'Ganancia/Porción';

  @override
  String get price_per_portion => 'Precio/Porción';

  @override
  String get force_overwrite_danger_zone => 'Zona de Peligro';

  @override
  String get force_overwrite_cloud_btn => 'Forzar Sobrescritura en la Nube';

  @override
  String get force_overwrite_first_confirm_title =>
      'Forzar Sobrescritura en la Nube';

  @override
  String get force_overwrite_first_confirm_desc =>
      'Esto SOBRESCRIBIRÁ permanentemente todos los datos en la nube con su copia local. Esta acción es irreversible.';

  @override
  String get force_overwrite_understand_risk => 'Sí, entiendo el riesgo';

  @override
  String get force_overwrite_challenge_title =>
      'Escribe OVERWRITE para Confirmar';

  @override
  String get force_overwrite_challenge_desc =>
      'Para evitar pérdidas accidentales, escribe OVERWRITE a continuación para continuar.';

  @override
  String get force_overwrite_challenge_placeholder => 'OVERWRITE';

  @override
  String get force_overwrite_confirm_final_btn => 'Confirmar Sobrescritura';

  @override
  String get force_overwrite_success_toast =>
      'Los datos en la nube se han sobrescrito con éxito con la copia local.';

  @override
  String get force_overwrite_failure_toast =>
      'Error al sobrescribir los datos en la nube.';

  @override
  String get settings_about_developer => 'Desarrollador';

  @override
  String get settings_about_developer_name => 'Esteban Z.';

  @override
  String get settings_about_developer_role =>
      'Creador & Desarrollador Principal';

  @override
  String get settings_about_developer_email => 'kbradevp@gmail.com';

  @override
  String get settings_about_email_copied => 'Correo copiado al portapapeles';

  @override
  String get settings_about_copy_email => 'Copiar Correo';

  @override
  String get settings_about_db_schema => 'Esquema DB';

  @override
  String get settings_about_channel_beta => 'Canal Beta';

  @override
  String get settings_about_channel_stable => 'Canal Estable';

  @override
  String get settings_about_changelog => 'Registro de Cambios';

  @override
  String get settings_about_changelog_desc =>
      'Consulta las notas de versión e historial de novedades';

  @override
  String get settings_about_privacy_terms => 'Términos y Privacidad';

  @override
  String get settings_about_privacy_terms_desc =>
      'Consulta nuestra política de datos y privacidad';

  @override
  String get settings_about_licenses => 'Licencias de Código Abierto';

  @override
  String get settings_about_licenses_desc =>
      'Consulta las licencias y librerías de terceros';

  @override
  String get settings_about_debug_logs => 'Diagnóstico y Depuración (Beta)';

  @override
  String get settings_about_debug_logs_desc =>
      'Inspecciona el registro de eventos y diagnóstico del sistema';

  @override
  String get settings_about_logs_copied => 'Registros copiados al portapapeles';

  @override
  String get settings_about_logs_clear => 'Limpiar Registros';

  @override
  String get settings_about_logs_copy => 'Copiar Todo';

  @override
  String get settings_about_logs_empty => 'No hay registros grabados todavía';

  @override
  String get settings_about_version_current => 'Actual';

  @override
  String get settings_about_logs_test => 'Probar Registro';

  @override
  String get settings_about_badge_beta => 'BETA';

  @override
  String get settings_about_privacy_storage_title =>
      'Almacenamiento Local Prioritario';

  @override
  String get settings_about_privacy_storage_desc =>
      'Tus ingredientes, recetas y costos se almacenan localmente en tu dispositivo mediante SQLite (Drift). Tus datos nunca salen de tu control sin tu consentimiento.';

  @override
  String get settings_about_privacy_sync_title =>
      'Sincronización en la Nube Opcional';

  @override
  String get settings_about_privacy_sync_desc =>
      'La sincronización con Firebase y Google Drive es 100% opcional. Solo se activa si eliges iniciar sesión con tu cuenta.';

  @override
  String get settings_about_privacy_ownership_title =>
      'Propiedad Total de tus Datos';

  @override
  String get settings_about_privacy_ownership_desc =>
      'Tus recetas y cálculos de rentabilidad son de tu exclusiva propiedad intelectual. Chef&Cost no comparte ni comercializa tu información.';

  @override
  String get settings_about_privacy_ads_title =>
      'Sin Rastreadores Publicitarios';

  @override
  String get settings_about_privacy_ads_desc =>
      'No utilizamos herramientas de rastreo publicitario de terceros ni vendemos datos personales.';

  @override
  String get settings_about_privacy_permissions_title => 'Permisos del Sistema';

  @override
  String get settings_about_privacy_permissions_desc =>
      'La aplicación únicamente solicita permisos de notificaciones y audio para avisarte cuando finaliza un temporizador de cocción.';

  @override
  String get cloud_sync_load_local_backup_btn =>
      'Cargar Copia de Seguridad Local';

  @override
  String get cloud_sync_load_local_backup_desc =>
      'Selecciona un archivo .sqlite de respaldo de tu dispositivo para restaurar tus recetas y costos.';

  @override
  String get cloud_sync_load_local_backup_confirm_title =>
      '¿Cargar Copia de Seguridad Local?';

  @override
  String cloud_sync_load_local_backup_confirm_desc(String fileName) {
    return 'Se reemplazarán todas las recetas e ingredientes actuales con el archivo seleccionado ($fileName). Esta acción no se puede deshacer. ¿Deseas continuar?';
  }

  @override
  String get cloud_sync_load_local_backup_success =>
      'Copia de seguridad local cargada con éxito.';

  @override
  String get cloud_sync_load_local_backup_invalid =>
      'El archivo seleccionado no es una base de datos SQLite válida.';

  @override
  String get cloud_sync_local_backup_title => 'Copia Local y Restauración';

  @override
  String get cloud_sync_local_backup_desc =>
      'Gestiona copias de seguridad directamente en tu dispositivo sin requerir servicios en la nube.';

  @override
  String get cloud_sync_export_local_backup_btn =>
      'Exportar Copia al Dispositivo';

  @override
  String get cloud_sync_export_local_backup_success =>
      'Copia de seguridad guardada exitosamente en el dispositivo.';

  @override
  String get settings_about_changelog_loading =>
      'Cargando notas de la versión...';

  @override
  String get settings_about_changelog_empty =>
      'No se encontraron notas de versión.';

  @override
  String get settings_about_changelog_error =>
      'No se pudieron cargar las notas de la versión.';

  @override
  String get settings_about_changelog_retry => 'Reintentar';

  @override
  String get settings_about_changelog_refresh => 'Actualizar';

  @override
  String get tutorial_replay_title => 'Tutorial Interactivo';

  @override
  String get tutorial_replay_subtitle =>
      'Repetir la guía paso a paso de gestos, atajos y funciones clave';

  @override
  String get tutorial_replay_button => 'Repetir Tutorial';

  @override
  String get tutorial_replay_reset_toast =>
      'Tutorial reiniciado. Iniciando guía interactiva...';

  @override
  String tutorial_step_counter(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get tutorial_action_next => 'Siguiente';

  @override
  String get tutorial_action_prev => 'Anterior';

  @override
  String get tutorial_action_skip => 'Omitir Tutorial';

  @override
  String get tutorial_action_finish => '¡Comenzar!';

  @override
  String get tutorial_target_nav_title => 'Navegación Adaptativa y Gestos';

  @override
  String get tutorial_target_nav_desc =>
      'Cambia fluidamente entre Recetas, Ingredientes, Herramientas y Ajustes.';

  @override
  String get tutorial_target_nav_hint =>
      'Consejo de gesto: ¡Desliza horizontalmente (Swipe) para cambiar de pestaña al instante!';

  @override
  String get tutorial_target_quick_actions_title => 'Atajos de Acción Rápida';

  @override
  String get tutorial_target_quick_actions_desc =>
      'Crea nuevas recetas, calcula costos o registra ingredientes al vuelo.';

  @override
  String get tutorial_target_quick_actions_hint =>
      'Consejo: Toca \'Nueva Receta\' o \'Nuevo Ingrediente\' para acceder directamente.';

  @override
  String get tutorial_target_recipes_title => 'Recetas y Pulsación Larga';

  @override
  String get tutorial_target_recipes_desc =>
      'Explora tu catálogo con métricas financieras y cálculo de costos en vivo.';

  @override
  String get tutorial_target_recipes_hint =>
      'Gesto oculto: ¡Mantén pulsada (Long-press) cualquier receta para ver costos e ingredientes al instante!';

  @override
  String get tutorial_target_tools_title =>
      'Herramientas y Multitemporizadores';

  @override
  String get tutorial_target_tools_desc =>
      'Usa el Conversor de Medidas, Regla de Tres y Temporizadores de cocina múltiples.';

  @override
  String get tutorial_target_tools_hint =>
      'Función clave: Los temporizadores siguen corriendo en segundo plano con avisos sonoros.';

  @override
  String get tutorial_target_settings_title =>
      'Sincronización en la Nube y Ajustes';

  @override
  String get tutorial_target_settings_desc =>
      'Personaliza temas, sincroniza con Firebase y administra copias de seguridad.';

  @override
  String get tutorial_target_settings_hint =>
      'Puedes repetir este tutorial interactivo en cualquier momento desde Ajustes.';

  @override
  String get tutorial_help_tooltip => 'Ver tutorial guiado';

  @override
  String get tutorial_recipe_list_hold_title => 'Opciones Rápidas de Receta';

  @override
  String get tutorial_recipe_list_hold_desc =>
      'Toca cualquier receta para abrirla y editarla. ¡Pero hay un atajo oculto aquí!';

  @override
  String get tutorial_recipe_list_hold_hint =>
      'Mantén presionada esta receta para ver más opciones: Escalar porciones, Duplicar, Editar o Eliminar directamente desde la lista.';

  @override
  String get tutorial_recipe_list_finance_title => 'Resumen Financiero Directo';

  @override
  String get tutorial_recipe_list_finance_desc =>
      'Cada receta muestra en vivo su Costo Total, Ganancia Estimada y Precio de Venta por porción.';

  @override
  String get tutorial_recipe_list_finance_hint =>
      'Consejo: Estos valores se recalculan automáticamente si cambian los costos de ingredientes o las porciones.';

  @override
  String get tutorial_editor_finance_title =>
      'Finanzas y Márgenes de la Receta';

  @override
  String get tutorial_editor_finance_desc =>
      'Calcula el costo total, costo por porción, margen de beneficio deseado, costos indirectos y precio de venta objetivo.';

  @override
  String get tutorial_editor_finance_hint =>
      'Acción clave: Toca la barra inferior de finanzas para desplegar la calculadora completa de márgenes y precios.';

  @override
  String get tutorial_editor_scale_bar_title =>
      'Escala de Porciones y Multiplicadores';

  @override
  String get tutorial_editor_scale_bar_desc =>
      'Escala rápidamente las cantidades por porciones personalizadas o multiplicadores (1/4x, 1/2x, 1x, 2x, 3x) sin alterar la receta base.';

  @override
  String get tutorial_editor_scale_bar_hint =>
      'Consejo: Desliza horizontalmente para ver todas las opciones de escala. Toca cualquier opción para recalcular al instante.';

  @override
  String get tutorial_editor_gestures_title =>
      'Contadores y Organización de Pasos';

  @override
  String get tutorial_editor_gestures_desc =>
      'Supervisa el tamaño de la receta con insignias de contador en los encabezados y números de índice para ingredientes y pasos.';

  @override
  String get tutorial_editor_gestures_hint =>
      'Gestos: Arrastra para reordenar pasos o ingredientes. Las insignias reflejan los totales dinámicamente en tiempo real.';

  @override
  String get tutorial_editor_ingredient_hold_title =>
      'Acciones Desplegables del Ingrediente';

  @override
  String get tutorial_editor_ingredient_hold_desc =>
      'Toca la cantidad para editarla directamente, o mantén presionado cualquier ingrediente para desplegar sus acciones.';

  @override
  String get tutorial_editor_ingredient_hold_hint =>
      'Menú desplegable: Escalar por ingrediente, Editar detalles, Fusionar o Eliminar directamente en la lista.';

  @override
  String get sample_manufacturing_recipe_title =>
      'Galletas de Mantequilla (Lote Producción)';

  @override
  String get sample_manufacturing_recipe_desc =>
      'Lote estándar de manufactura con fórmula 3:2:1 para costeo de producción, control de rendimiento y cálculo de margen industrial.';

  @override
  String get sample_manufacturing_yield_name => 'piezas';

  @override
  String get sample_manufacturing_flour_name => 'Harina de Trigo 0000';

  @override
  String get sample_manufacturing_butter_name => 'Mantequilla sin Sal';

  @override
  String get sample_manufacturing_sugar_name => 'Azúcar Blanca Refinada';

  @override
  String get sample_manufacturing_step1 =>
      '[timer:Cremado Industrial|240] Batir la mantequilla a velocidad media-alta hasta punto pomada y blanqueo homogéneo.';

  @override
  String get sample_manufacturing_step2 =>
      'Tamizar la harina con el azúcar e incorporar a velocidad baja en 2 partes hasta unir sin sobreamasar.';

  @override
  String get sample_manufacturing_step3 =>
      '[timer:Horneado de Lote|900] Porcionar 24 piezas de masa, colocar en bandeja con papel sulfurizado y hornear a 180°C.';

  @override
  String get sample_manufacturing_badge => 'Muestra Temporal';

  @override
  String get sample_manufacturing_banner_desc =>
      'Receta de muestra temporal para pruebas de costeo y manufactura (3 ingredientes). No se guardará como receta permanente a menos que decidas guardarla.';

  @override
  String get sample_manufacturing_save_btn => 'Guardar como receta real';

  @override
  String get sample_manufacturing_dismiss_btn => 'Descartar muestra';

  @override
  String get sample_manufacturing_auto_removed =>
      'Tutorial completado. Se removió la receta de muestra temporal.';

  @override
  String get share_recipe_menu_title => 'Compartir';

  @override
  String get share_recipe_bottom_sheet_title => 'Compartir receta';

  @override
  String get share_recipe_format_chefy_title => 'Archivo Chef&Cost (.chefy)';

  @override
  String get share_recipe_format_chefy_subtitle =>
      'Archivo para abrir e importar en Chef&Cost en otro dispositivo';

  @override
  String get share_recipe_format_pdf_title => 'Ficha técnica en PDF (.pdf)';

  @override
  String get share_recipe_format_pdf_subtitle =>
      'Documento imprimible con ingredientes, costos y preparación';

  @override
  String get share_recipe_format_csv_title => 'Hoja de cálculo CSV (.csv)';

  @override
  String get share_recipe_format_csv_subtitle =>
      'Para abrir en Excel o Google Sheets con ingredientes y costos';

  @override
  String get share_recipe_generating => 'Generando archivo...';

  @override
  String get share_recipe_success => 'Receta compartida exitosamente';

  @override
  String get share_recipe_pdf_instructions_title => 'Modo de preparación';

  @override
  String get share_recipe_pdf_ingredients_title => 'Ingredientes y Costos';

  @override
  String get share_recipe_pdf_summary_title => 'Resumen financiero';

  @override
  String get share_recipe_pdf_cost_per_unit => 'Costo/Unidad';

  @override
  String get share_recipe_pdf_amount => 'Cantidad';

  @override
  String get share_recipe_pdf_unit => 'Unidad';

  @override
  String get share_recipe_pdf_subtotal => 'Subtotal';

  @override
  String get share_recipe_pdf_timers_title => 'Temporizadores';

  @override
  String get share_recipe_pdf_footer => 'Generado con Chef&Cost';

  @override
  String get share_recipe_with_cost => 'Con costos';

  @override
  String get share_recipe_without_cost => 'Sin costos (Cocina)';

  @override
  String get share_recipe_cost_options_title => 'Opciones de costo';

  @override
  String get share_recipe_format_pdf_subtitle_no_cost =>
      'Ficha de cocina con ingredientes, cantidades y pasos (sin precios)';

  @override
  String get share_recipe_format_csv_subtitle_no_cost =>
      'Hoja de cálculo con ingredientes, cantidades y pasos (sin precios)';

  @override
  String get import_recipe_button => 'Importar receta';

  @override
  String get import_recipe_dialog_title => 'Importar receta';

  @override
  String get import_recipe_dialog_desc =>
      '¿Deseas importar esta receta a tu colección?';

  @override
  String import_recipe_name_conflict_warning(String name) {
    return 'Ya existe una receta con este nombre. Se importará como \"$name\".';
  }

  @override
  String import_recipe_success(String name) {
    return 'Receta \"$name\" importada con éxito';
  }

  @override
  String get import_recipe_invalid_file =>
      'El archivo seleccionado no tiene un formato válido de Chef&Cost';

  @override
  String import_recipe_ingredients_count(int count) {
    return '$count ingredientes';
  }

  @override
  String import_recipe_steps_count(int count) {
    return '$count pasos';
  }

  @override
  String import_recipe_portions(String yield, String yieldName) {
    return 'Rendimiento: $yield $yieldName';
  }

  @override
  String get import_recipe_confirm_btn => 'Importar';

  @override
  String get import_recipe_open_now_action => 'Abrir';

  @override
  String get category_all => 'Todos';

  @override
  String get category_cocina => 'Cocina';

  @override
  String get category_pasteleria => 'Pastelería';

  @override
  String get category_cocteleria => 'Coctelería';

  @override
  String get category_label => 'Categoría';

  @override
  String get category_filter_tooltip => 'Filtrar por categoría';

  @override
  String get groups_title => 'Espacios de trabajo';

  @override
  String get group_default_name => 'Principal';

  @override
  String get group_switcher_tooltip => 'Cambiar espacio de trabajo';

  @override
  String get group_active_label => 'Espacio activo';

  @override
  String get group_add_new => 'Nuevo espacio';

  @override
  String get group_edit => 'Editar espacio';

  @override
  String get group_name_label => 'Nombre del espacio';

  @override
  String get group_name_hint => 'ej. Cocina Principal, Barú...';

  @override
  String get group_color_label => 'Color';

  @override
  String get group_icon_label => 'Ícono';

  @override
  String get group_delete => 'Eliminar espacio';

  @override
  String get group_delete_confirm =>
      '¿Estás seguro de que deseas eliminar este espacio de trabajo?';

  @override
  String get group_delete_cannot_last =>
      'No puedes eliminar el único espacio restante.';

  @override
  String group_switch_success(String name) {
    return 'Cambiado a $name';
  }

  @override
  String get group_all_workspaces => 'Todos los espacios';

  @override
  String get group_select_prompt =>
      'Selecciona un espacio para gestionar sus recetas';

  @override
  String get group_management_subtitle =>
      'Administra sucursales, cocinas y áreas de trabajo';

  @override
  String get group_toggle_visibility_hide => 'Ocultar espacio';

  @override
  String get group_toggle_visibility_show => 'Mostrar espacio';

  @override
  String group_visible_count(int visible, int total) {
    return '$visible/$total visibles';
  }

  @override
  String get settings_about_privacy_view_online =>
      'Ver Política de Privacidad Online';

  @override
  String get settings_about_privacy_delete_portal =>
      'Portal Web de Eliminación de Cuenta y Datos';

  @override
  String get cloud_sync_delete_account_btn =>
      'Eliminar cuenta y datos de la nube';

  @override
  String get cloud_sync_delete_account_title => 'Eliminar cuenta y datos';

  @override
  String get cloud_sync_delete_account_confirm_desc =>
      '¿Estás seguro de que deseas eliminar permanentemente tu cuenta y todos los datos sincronizados en la nube? Esta acción borrará tus recetas, ingredientes y copias de seguridad de Firestore y no se puede deshacer. Las recetas guardadas localmente en este dispositivo no se eliminarán.';

  @override
  String get cloud_sync_delete_account_password_prompt =>
      'Introduce tu contraseña para confirmar la eliminación:';

  @override
  String get cloud_sync_delete_account_confirm_btn =>
      'Eliminar definitivamente';

  @override
  String get cloud_sync_delete_account_deleting =>
      'Eliminando cuenta y datos de la nube...';

  @override
  String get cloud_sync_delete_account_success =>
      'Cuenta y datos en la nube eliminados con éxito.';

  @override
  String get cloud_sync_delete_account_reauth_required =>
      'Por seguridad, se requiere reautenticación reciente. Vuelve a iniciar sesión e inténtalo de nuevo.';

  @override
  String get cloud_sync_sign_in_canceled => 'Inicio de sesión cancelado.';

  @override
  String get cloud_sync_error_network =>
      'Sin conexión a internet. Verifica tu conexión e inténtalo de nuevo.';

  @override
  String get cloud_sync_error_drive_permission_denied =>
      'Permiso de Google Drive denegado. Concede el permiso para respaldar tus datos.';

  @override
  String get cloud_sync_revoke_google_btn => 'Desconectar y revocar acceso';

  @override
  String get cloud_sync_delete_cloud_data_btn => 'Eliminar datos de la nube';

  @override
  String get cloud_sync_delete_cloud_data_confirm_title =>
      '¿Eliminar todos los datos de la nube?';

  @override
  String get cloud_sync_delete_cloud_data_confirm_desc =>
      'Esto eliminará permanentemente todas las recetas, ingredientes y unidades almacenadas en Firestore. Los datos locales de este dispositivo no se eliminarán.';

  @override
  String get cloud_sync_delete_cloud_data_success =>
      'Datos de la nube eliminados con éxito.';

  @override
  String get cloud_sync_delete_all_backups_btn => 'Eliminar todas las copias';

  @override
  String get cloud_sync_delete_all_backups_confirm_title =>
      '¿Eliminar todas las copias en la nube?';

  @override
  String get cloud_sync_delete_all_backups_confirm_desc =>
      '¿Estás seguro de que deseas eliminar todas las copias de seguridad de Google Drive? Esta acción no se puede deshacer.';

  @override
  String get cloud_sync_delete_all_backups_success =>
      'Todas las copias en la nube han sido eliminadas.';

  @override
  String get cloud_sync_account_management_title => 'Gestión de cuenta y datos';

  @override
  String get cloud_sync_terms_dialog_title =>
      'Términos y Privacidad en la Nube';

  @override
  String get cloud_sync_terms_dialog_subtitle =>
      'Revisa y acepta cómo Chef&Cost sincroniza tus datos con Firebase y Google Drive antes de continuar.';

  @override
  String get cloud_sync_terms_firestore_title => 'Google Firebase Firestore';

  @override
  String get cloud_sync_terms_firestore_desc =>
      'Sincroniza tus recetas, costos de ingredientes y ajustes en tiempo real entre tus dispositivos autorizados.';

  @override
  String get cloud_sync_terms_drive_title => 'Google Drive (Carpeta AppData)';

  @override
  String get cloud_sync_terms_drive_desc =>
      'Sube copias de seguridad estrictamente a la carpeta oculta de la aplicación. Chef&Cost no puede acceder ni ver tus archivos personales de Google Drive.';

  @override
  String get cloud_sync_terms_privacy_title =>
      'Propiedad Intelectual y Privacidad 100%';

  @override
  String get cloud_sync_terms_privacy_desc =>
      'Tus recetas, rendimientos y cifras comerciales te pertenecen exclusivamente a ti. Tus datos nunca se venden, comparten ni analizan para terceros.';

  @override
  String get cloud_sync_terms_control_title =>
      'Control Total y Eliminación de Datos';

  @override
  String get cloud_sync_terms_control_desc =>
      'Puedes desconectar tu cuenta, revocar la autorización de Google o eliminar todos tus datos en la nube permanentemente en cualquier momento.';

  @override
  String get cloud_sync_terms_view_privacy =>
      'Ver Política de Privacidad online';

  @override
  String get cloud_sync_terms_accept_btn => 'Aceptar y continuar';

  @override
  String get cloud_sync_terms_decline_btn => 'Ahora no';

  @override
  String get cloud_sync_terms_banner_unaccepted =>
      'Debes aceptar los Términos y Privacidad en la nube antes de sincronizar con Firebase o Google Drive.';

  @override
  String get cloud_sync_terms_accepted_badge =>
      'Términos y Privacidad en la nube aceptados';

  @override
  String get cloud_sync_terms_review_btn => 'Ver términos';

  @override
  String get cloud_sync_terms_required_warning =>
      'Debes aceptar los términos de servicio y política de privacidad para conectarte a los servicios en la nube.';

  @override
  String get cloud_sync_in_progress => 'Sincronizando en segundo plano...';

  @override
  String get cloud_sync_error_prefix => 'Error de sincronización:';

  @override
  String get ad_free_pass_btn_label => 'Pase sin anuncios';

  @override
  String get ad_free_pass_btn_label_8h => 'Sin anuncios (8h)';

  @override
  String ad_free_pass_active_badge(String time) {
    return '$time sin anuncios';
  }

  @override
  String get ad_free_pass_unlocked_success =>
      '¡Pase de 8 horas sin anuncios activado! Disfruta cocinando sin interrupciones.';

  @override
  String get ad_free_pass_load_error =>
      'No se pudo cargar el anuncio con recompensa. Por favor intenta de nuevo más tarde.';

  @override
  String get ad_free_pass_loading => 'Cargando anuncio...';

  @override
  String get cloud_sync_subscription_required =>
      'La sincronización en la nube y las copias de seguridad requieren una suscripción activa a Cloud Sync.';

  @override
  String get cloud_sync_subscription_monthly =>
      'Cloud Sync Mensual (\$1.99/mes)';

  @override
  String get cloud_sync_subscription_annual => 'Cloud Sync Anual (\$14.99/año)';

  @override
  String get ad_sponsored_recipe => 'Receta patrocinada';

  @override
  String get ad_sponsored_ingredient => 'Ingrediente patrocinado';

  @override
  String get ad_badge_label => 'ANUNCIO';

  @override
  String get ad_card_subtitle => 'Chef&Cost • Ver pase para quitar';

  @override
  String get ad_free_pass_button => '8h sin anuncios';

  @override
  String get ad_free_pass_watch_prompt =>
      'Mira un video corto para desactivar los anuncios por 8 horas';

  @override
  String ad_free_pass_active(String time) {
    return 'Sin anuncios: quedan $time';
  }

  @override
  String get ad_free_pass_unlocked_snackbar =>
      '¡Anuncios desactivados por las próximas 8 horas!';

  @override
  String get ad_free_pass_error_snackbar =>
      'No se pudo cargar el anuncio. Inténtalo más tarde.';

  @override
  String get ad_sponsored_label => 'Publicidad';

  @override
  String get subscription_card_title => 'Plan Cloud Sync y Sin Anuncios';

  @override
  String get subscription_card_subtitle =>
      'Desbloquea copias en la nube en tiempo real entre dispositivos y elimina todos los anuncios para siempre.';

  @override
  String get subscription_benefit_cloud =>
      'Respaldo en la nube en tiempo real y sincronización multidispositivo';

  @override
  String get subscription_benefit_ad_free =>
      'Eliminación permanente del 100% de anuncios';

  @override
  String get subscription_monthly_title => 'Plan Mensual';

  @override
  String get subscription_monthly_price => '\$1.99 / mes';

  @override
  String get subscription_monthly_btn => 'Suscribirse \$1.99/mes';

  @override
  String get subscription_annual_title => 'Plan Anual';

  @override
  String get subscription_annual_price => '\$14.99 / año';

  @override
  String get subscription_annual_btn => 'Suscribirse \$14.99/año';

  @override
  String get subscription_annual_savings_badge => 'Ahorra 37% • Mejor Valor';

  @override
  String get subscription_restore_btn => 'Restaurar compras';

  @override
  String get subscription_active_badge => 'Premium Activo';

  @override
  String get subscription_active_plan_monthly =>
      'Plan Activo: Mensual (\$1.99/mes) • Cloud Sync y Sin Anuncios';

  @override
  String get subscription_active_plan_annual =>
      'Plan Activo: Anual (\$14.99/año) • Cloud Sync y Sin Anuncios';

  @override
  String get subscription_active_plan_lifetime =>
      'Plan Activo: Pase Vitalicio (VIP) • Cloud Sync y Sin Anuncios';

  @override
  String get cloud_sync_copy_uid => 'Copiar UID';

  @override
  String get cloud_sync_uid_copied =>
      '¡UID de usuario copiado al portapapeles!';

  @override
  String get subscription_activated_success =>
      '¡Suscripción activada! Cloud Sync y eliminación permanente de anuncios desbloqueados.';

  @override
  String get subscription_restored_success => 'Compras restauradas con éxito.';

  @override
  String get subscription_restore_none_found =>
      'No se encontraron compras activas anteriores para restaurar.';

  @override
  String get subscription_purchase_canceled => 'La compra fue cancelada.';

  @override
  String get subscription_store_unavailable =>
      'La tienda no está disponible en este momento. Inténtalo más tarde.';

  @override
  String get ad_free_popup_title => 'Pase de 8 Horas Sin Anuncios';

  @override
  String get ad_free_popup_description =>
      'Mira un video corto con recompensa para desactivar todos los anuncios en Chef&Cost durante las próximas 8 horas.';

  @override
  String get ad_free_popup_watch_btn =>
      'Ver anuncio para quitar anuncios por 8 horas';

  @override
  String get ad_free_popup_active_title => 'Pase Sin Anuncios Activo';

  @override
  String get ad_free_popup_active_subtitle =>
      'Todos los anuncios están ocultos actualmente en la aplicación.';

  @override
  String ad_free_popup_remaining_time(String time) {
    return 'Tiempo restante: $time';
  }

  @override
  String get ad_free_popup_extend_btn => 'Ver otro anuncio (Reiniciar a 8h)';

  @override
  String get ad_free_popup_upgrade_divider =>
      '¿Quieres eliminar anuncios para siempre + Cloud Sync?';

  @override
  String get tutorial_ingredients_filter_title =>
      'Filtros por Categoría y Búsqueda';

  @override
  String get tutorial_ingredients_filter_desc =>
      'Filtra tu catálogo de ingredientes entre Sólidos, Líquidos y Piezas para encontrar insumos en segundos.';

  @override
  String get tutorial_ingredients_filter_hint =>
      'Consejo: ¡Si buscas un ingrediente que aún no existe, podrás crearlo directamente desde los resultados!';

  @override
  String get tutorial_ingredients_item_title =>
      'Costo Unitario y Actualización Global';

  @override
  String get tutorial_ingredients_item_desc =>
      'Cada ingrediente muestra su precio de compra, cantidad base y unidad. Tócalo para editar sus datos o comparar y fusionar duplicados.';

  @override
  String get tutorial_ingredients_item_hint =>
      'Costeo inteligente: Al actualizar el precio de un ingrediente aquí, se recalcula automáticamente el costo y margen de todas las recetas que lo usan.';

  @override
  String get tutorial_ingredient_editor_form_title =>
      'Costo de Compra y Unidad Base';

  @override
  String get tutorial_ingredient_editor_form_desc =>
      'Ingresa cuánto pagas por una cantidad y unidad de medida específica. Al guardar, se actualizarán todas las recetas que usen este ingrediente.';

  @override
  String get tutorial_ingredient_editor_form_hint =>
      'Consejo: Si cambias entre unidades compatibles (como gramos a kilogramos), las recetas vinculadas convierten sus cantidades automáticamente.';

  @override
  String get tutorial_ingredient_editor_compare_title =>
      'Comparar Precios y Fusionar Duplicados';

  @override
  String get tutorial_ingredient_editor_compare_desc =>
      'Los ingredientes similares de tu catálogo aparecen aquí automáticamente. Toca Comparar para ver sus precios normalizados lado a lado y descubrir cuál es más económico.';

  @override
  String get tutorial_ingredient_editor_compare_hint =>
      'Catálogo limpio: En la pantalla de comparación, elige el ingrediente que prefieras y toca Fusionar para unificar duplicados en todas tus recetas.';

  @override
  String get offline_ad_pro_title => 'Chef&Cost Cloud Sync y Pro';

  @override
  String get offline_ad_pro_subtitle =>
      'Sincroniza recetas entre dispositivos y elimina anuncios para siempre';

  @override
  String get offline_ad_costing_title => 'Protege tus Márgenes de Cocina';

  @override
  String get offline_ad_costing_subtitle =>
      'Pásate a Pro para respaldo en la nube y cero anuncios';

  @override
  String get offline_ad_pass_title => '¿Quieres 8 Horas Sin Anuncios?';

  @override
  String get offline_ad_pass_subtitle =>
      'Conéctate a internet para ver 1 video corto o pásate a Pro';

  @override
  String get offline_ad_cta => 'Sin Anuncios';

  @override
  String get timer_finished_notification_title => '¡Temporizador Finalizado!';

  @override
  String timer_finished_notification_body(String name, String time) {
    return '$name ha terminado a las $time.';
  }

  @override
  String get delete_account_send_email =>
      'Enviar correo de solicitud de eliminación';

  @override
  String get delete_account_back_to_home => 'Volver al inicio';

  @override
  String get privacy_policy_email_button => 'Correo';

  @override
  String recipe_list_error_scaling(String error) {
    return 'Error al escalar la receta: $error';
  }

  @override
  String common_error_with_details(String error) {
    return 'Error: $error';
  }

  @override
  String get privacy_policy_compliance_subtitle =>
      'Cumplimiento Google Play Store • Paquete: com.chefandcost.app';

  @override
  String get privacy_policy_delete_desc =>
      'Tienes control total sobre tus datos. Puedes eliminar tu cuenta y todas las copias en la nube directamente desde la app o desde nuestro portal web.';

  @override
  String get delete_account_policy_title => 'Política de eliminación de datos';

  @override
  String delete_account_current_account(String account) {
    return 'Cuenta actual: $account';
  }

  @override
  String get delete_account_signed_in_fallback => 'Sesión iniciada';

  @override
  String get delete_account_email_request_title =>
      'Solicitar eliminación de cuenta y datos por correo';

  @override
  String get delete_account_email_request_desc =>
      'Si desinstalaste la aplicación o no puedes acceder a tu dispositivo, puedes enviar una solicitud por correo a nuestro equipo de soporte. Eliminaremos permanentemente tu cuenta y todos los documentos sincronizados en Firestore en un plazo de 48 horas.';

  @override
  String compare_per_quantity(String quantity, String unit) {
    return 'por $quantity $unit';
  }

  @override
  String get settings_about_channel_alpha => 'Canal Alpha';

  @override
  String get mold_calc_title => 'Calculadora de Moldes';

  @override
  String get mold_calc_short_title => 'Molde';

  @override
  String get mold_calc_desc =>
      'Escala recetas entre moldes, resuelve dimensiones equivalentes y optimiza porciones.';

  @override
  String get mold_calc_tab_scale => 'Escalar y Convertir';

  @override
  String get mold_calc_tab_portion => 'Porciones y Rendimiento';

  @override
  String get mold_calc_source_mold => 'Molde Origen';

  @override
  String get mold_calc_target_mold => 'Molde Destino';

  @override
  String get mold_calc_swap_molds => 'Intercambiar origen y destino';

  @override
  String get mold_calc_reset => 'Restablecer';

  @override
  String get mold_calc_presets => 'Preajustes';

  @override
  String get mold_calc_save_custom => 'Guardar molde personalizado';

  @override
  String get mold_calc_delete_custom => 'Eliminar molde personalizado';

  @override
  String get mold_calc_custom_name_hint => 'Ej. Savarin Abuela 23 cm';

  @override
  String get mold_calc_custom_saved_toast => 'Molde personalizado guardado';

  @override
  String get mold_calc_cancel => 'Cancelar';

  @override
  String get mold_calc_save => 'Guardar';

  @override
  String get mold_calc_select_preset => 'Seleccionar Molde Preajustado';

  @override
  String get mold_calc_shape_cylinder => 'Redondo / Cilindro';

  @override
  String get mold_calc_shape_square => 'Cuadrado';

  @override
  String get mold_calc_shape_rectangular => 'Rectangular / Plancha';

  @override
  String get mold_calc_shape_frustum => 'Redondo Cónico / Cono';

  @override
  String get mold_calc_shape_rect_frustum => 'Budinera Cónica';

  @override
  String get mold_calc_shape_v_channel => 'Canal en V';

  @override
  String get mold_calc_shape_annular => 'Tubo Central / Savarin / Bundt';

  @override
  String get mold_calc_shape_spherical_cap => 'Domo / Semiesfera';

  @override
  String get mold_calc_shape_u_channel => 'Canal en U / Medio Cilindro';

  @override
  String get mold_calc_shape_polygon => 'Polígono Regular';

  @override
  String get mold_calc_shape_heart => 'Corazón / Pétalo';

  @override
  String get mold_calc_shape_water_displacement => 'Desplazamiento de Agua';

  @override
  String get mold_calc_shape_multi_cavity => 'Bandeja Multicavidad';

  @override
  String get mold_calc_dim_diameter => 'Diámetro (cm)';

  @override
  String get mold_calc_dim_bottom_diameter => 'Ø Inferior (cm)';

  @override
  String get mold_calc_dim_top_diameter => 'Ø Superior (cm)';

  @override
  String get mold_calc_dim_side => 'Lado (cm)';

  @override
  String get mold_calc_dim_length => 'Largo (cm)';

  @override
  String get mold_calc_dim_width => 'Ancho (cm)';

  @override
  String get mold_calc_dim_bottom_length => 'Largo Inferior (cm)';

  @override
  String get mold_calc_dim_bottom_width => 'Ancho Inferior (cm)';

  @override
  String get mold_calc_dim_top_length => 'Largo Superior (cm)';

  @override
  String get mold_calc_dim_top_width => 'Ancho Superior (cm)';

  @override
  String get mold_calc_dim_height => 'Altura (cm)';

  @override
  String get mold_calc_dim_slant_height => 'Generatriz (cm)';

  @override
  String get mold_calc_use_slant_height => 'Usar generatriz';

  @override
  String get mold_calc_dim_tube_bottom => 'Ø Tubo Inferior (cm)';

  @override
  String get mold_calc_dim_tube_top => 'Ø Tubo Superior (cm)';

  @override
  String get mold_calc_dim_tube_height => 'Altura del Tubo (cm)';

  @override
  String get mold_calc_dim_fluting => 'Factor de Relieve (η)';

  @override
  String get mold_calc_dim_sides_n => 'Lados (n)';

  @override
  String get mold_calc_dim_shape_factor => 'Factor de Forma';

  @override
  String get mold_calc_dim_measured_ml => 'Volumen Medido (ml)';

  @override
  String get mold_calc_dim_fill_curve => 'Exponente de Curva';

  @override
  String get mold_calc_dim_cavities => 'Cavidades (N)';

  @override
  String get mold_calc_multi_cavity_toggle => 'Bandeja multicavidad';

  @override
  String get mold_calc_cavity_shape => 'Forma de Cavidad';

  @override
  String get mold_calc_cat_round => 'Moldes Redondos';

  @override
  String get mold_calc_cat_square => 'Moldes Cuadrados';

  @override
  String get mold_calc_cat_gn_sheet => 'Gastronorm y Planchas';

  @override
  String get mold_calc_cat_loaf => 'Budineras y Pan de Molde';

  @override
  String get mold_calc_cat_tube_bundt => 'Tubo, Savarin y Bundt';

  @override
  String get mold_calc_cat_tart => 'Aros de Tarta';

  @override
  String get mold_calc_cat_custom => 'Moldes Personalizados';

  @override
  String get mold_calc_fill_profile_label => 'Tipo de Mezcla / Relleno';

  @override
  String mold_calc_fill_ratio_label(String percent) {
    return 'Nivel de Llenado: $percent%';
  }

  @override
  String get mold_calc_link_fill_profiles => 'Sincronizar perfil de llenado';

  @override
  String get mold_calc_fill_chiffon => 'Chiffon / Genoise / Bizcochuelo (62%)';

  @override
  String get mold_calc_fill_butter => 'Budín / Torta de Manteca (72%)';

  @override
  String get mold_calc_fill_brownie => 'Brownie / Cheesecake / Tarta (88%)';

  @override
  String get mold_calc_fill_mousse => 'Mousse / Entremet / Gelatina (98%)';

  @override
  String get mold_calc_fill_custom => 'Llenado Personalizado %';

  @override
  String get mold_calc_equiv_toggle => 'Buscar Dimensión Equivalente';

  @override
  String get mold_calc_equiv_solve_primary => 'Resolver Ancho / Ø';

  @override
  String get mold_calc_equiv_solve_height => 'Resolver Altura';

  @override
  String get mold_calc_equiv_result_title => 'Dimensión Equivalente Encontrada';

  @override
  String mold_calc_equiv_result_desc(String value, String volume) {
    return 'Dimensión calculada: $value cm → alcanza $volume ml (1.00×)';
  }

  @override
  String get mold_calc_equiv_apply_btn => 'Aplicar al Destino';

  @override
  String get mold_calc_equiv_no_solution =>
      'No es posible igualar el volumen con las restricciones actuales.';

  @override
  String get mold_calc_summary_title => 'Resumen de Escalamiento';

  @override
  String get mold_calc_factor_kv => 'Factor de Volumen (k_V)';

  @override
  String get mold_calc_factor_ka => 'Factor de Área (k_A)';

  @override
  String get mold_calc_effective_volume => 'Volumen Efectivo';

  @override
  String get mold_calc_fill_height => 'Altura de Llenado';

  @override
  String get mold_calc_depth_ratio => 'Relación de Profundidad';

  @override
  String get mold_calc_leftover_batter => 'Mezcla Sobrante (receta 1×)';

  @override
  String get mold_calc_extra_batter_needed => 'Mezcla Faltante (receta 1×)';

  @override
  String get mold_calc_exact_match => 'Coincidencia exacta de volumen';

  @override
  String mold_calc_unscaled_fill(String height, String percent) {
    return 'Llenado 1× sin escalar en destino: $height cm ($percent%)';
  }

  @override
  String get mold_calc_overflows_target =>
      '¡La receta 1× desborda el molde destino!';

  @override
  String get mold_calc_apply_to_recipe => 'Aplicar a Receta';

  @override
  String get mold_calc_select_recipe_title => 'Elegir Receta para Escalar';

  @override
  String get mold_calc_no_recipes_copy_msg =>
      'No hay recetas guardadas. Copia el factor para usarlo donde quieras.';

  @override
  String get mold_calc_copy_factor => 'Copiar Factor';

  @override
  String mold_calc_copied_factor_toast(String factor) {
    return 'Factor copiado: $factor×';
  }

  @override
  String mold_calc_applied_factor_toast(String factor) {
    return 'Factor de molde aplicado: $factor×';
  }

  @override
  String get mold_calc_thermal_title => 'Alertas Térmicas y de Horneado';

  @override
  String get mold_calc_thermal_shallow_title =>
      'Alerta: Capa Delgada / Horneado Rápido';

  @override
  String get mold_calc_thermal_shallow_desc =>
      'La mezcla quedará más baja o con mayor exposición superficial. Reduce el tiempo y vigila los bordes para que no se seque.';

  @override
  String get mold_calc_thermal_deep_title =>
      'Alerta: Capa Profunda / Horneado Lento';

  @override
  String get mold_calc_thermal_deep_desc =>
      'Mayor altura de masa y menor relación superficie/volumen. Baja levemente la temperatura, extiende el tiempo o usa clavo difusor.';

  @override
  String get mold_calc_thermal_overflow_title => 'Riesgo de Desborde';

  @override
  String get mold_calc_thermal_overflow_desc =>
      'El porcentaje de llenado supera el máximo recomendado para este tipo de mezcla y puede desbordar al hornear.';

  @override
  String get mold_calc_thermal_optimal_title => 'Perfil Térmico Equilibrado';

  @override
  String get mold_calc_thermal_optimal_desc =>
      'La profundidad y exposición térmica son equivalentes; el tiempo y temperatura de cocción serán similares.';

  @override
  String get mold_calc_preview_cross_section => 'Corte Transversal y Llenado';

  @override
  String get mold_calc_preview_top_down => 'Vista Superior de Cortes';

  @override
  String get mold_calc_preview_source_short => 'Orig';

  @override
  String get mold_calc_preview_target_short => 'Dest';

  @override
  String get mold_calc_portion_mold_select => 'Molde a Porcionar';

  @override
  String get mold_calc_portion_strategy => 'Estrategia de Corte';

  @override
  String get mold_calc_portion_presets => 'Preajustes de Corte';

  @override
  String get mold_calc_cut_radial => 'Cuñas Radiales';

  @override
  String get mold_calc_cut_concentric => 'Anillos Concéntricos';

  @override
  String get mold_calc_cut_grid => 'Grilla Cartesiana';

  @override
  String get mold_calc_cut_linear => 'Rebanadas Lineales';

  @override
  String get mold_calc_portion_full_count => 'Porciones Enteras';

  @override
  String get mold_calc_portion_vol_each => 'Volumen / Porción';

  @override
  String get mold_calc_portion_area_each => 'Área / Porción';

  @override
  String get mold_calc_portion_waste_merma => 'Merma (Descarte)';

  @override
  String get mold_calc_portion_arc_width => 'Arco Exterior Objetivo (cm)';

  @override
  String get mold_calc_portion_fixed_slices => 'Cantidad Fija de Cortes';

  @override
  String get mold_calc_portion_use_fixed_slices => 'Fijar número de porciones';

  @override
  String get mold_calc_portion_inner_diameter => 'Ø Anillo Interno (cm)';

  @override
  String get mold_calc_portion_piece_length => 'Largo de Pieza (cm)';

  @override
  String get mold_calc_portion_piece_width => 'Ancho de Pieza (cm)';

  @override
  String get mold_calc_portion_edge_trim => 'Refile de Bordes (cm)';

  @override
  String get mold_calc_portion_slice_thickness => 'Grosor de Rebanada (cm)';

  @override
  String get mold_calc_portion_end_trim => 'Descarte en Puntas (cm)';

  @override
  String get mold_calc_portion_rotated_badge =>
      'Rotado 90° para máximo rendimiento';

  @override
  String mold_calc_portion_ring_breakdown(int inner, int outer) {
    return 'Anillo interno: $inner • Anillo externo: $outer';
  }

  @override
  String get mold_calc_err_non_positive =>
      'Todas las dimensiones deben ser mayores que 0.';

  @override
  String get mold_calc_err_negative_bottom =>
      'La dimensión inferior no puede ser negativa.';

  @override
  String get mold_calc_err_both_zero =>
      'Las dimensiones superior e inferior no pueden ser ambas 0.';

  @override
  String get mold_calc_err_fill_ratio =>
      'El porcentaje de llenado debe estar entre 1% y 100%.';

  @override
  String get mold_calc_err_fill_height =>
      'La altura de llenado no puede superar la altura del molde.';

  @override
  String get mold_calc_err_slant_height =>
      'La generatriz debe superar la diferencia de radios |r_sup − r_inf|.';

  @override
  String get mold_calc_err_tube_exceeds_outer =>
      'El diámetro del tubo central debe ser menor al diámetro exterior.';

  @override
  String get mold_calc_err_tube_height =>
      'La altura del tubo debe ser positiva y no superar la altura total.';

  @override
  String get mold_calc_err_fluting =>
      'El factor de relieve (η) debe estar entre 0.80 y 1.00.';

  @override
  String get mold_calc_err_spherical_cap =>
      'La altura del domo no puede superar el radio (diámetro / 2).';

  @override
  String get mold_calc_err_polygon_sides =>
      'Un polígono regular requiere al menos 3 lados.';

  @override
  String get mold_calc_err_shape_factor =>
      'El factor de forma debe estar entre 0 y 1.';

  @override
  String get mold_calc_err_cavity_count =>
      'La cantidad de cavidades debe ser al menos 1.';

  @override
  String get mold_calc_err_nested_cavity =>
      'No se permiten moldes multicavidad anidados.';

  @override
  String get mold_calc_err_portion_dim =>
      'Las dimensiones de corte deben ser mayores que 0.';

  @override
  String get mold_calc_err_edge_trim =>
      'El margen de refile supera el tamaño útil del molde.';
}
