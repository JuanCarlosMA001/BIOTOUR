-- El usuario de la aplicación (biotour_app) solo tiene privilegios sobre "biotour"
-- (los otorga la imagen de MySQL). Aquí se le permite además crear/borrar la base
-- temporal que usa pytest ("test_biotour"). Nunca se usa root desde Django.
GRANT ALL PRIVILEGES ON `test\_biotour`.* TO 'biotour_app'@'%';
FLUSH PRIVILEGES;
