extends Node

const FCM_PLUGIN_NAME = "GodotFCM"
const TOKEN_SAVE_PATH = "user://fcm_token.save"

var fcm_plugin #: JNISingleton

func _ready():
	if Engine.has_singleton(FCM_PLUGIN_NAME):
		print("GodotFCM plugin found. Initializing...")
		fcm_plugin = Engine.get_singleton(FCM_PLUGIN_NAME)

		fcm_plugin.initialized.connect(_on_firebase_initialized)
		fcm_plugin.initialization_failed.connect(_on_initialization_failed)
		fcm_plugin.permission_request_completed.connect(_on_permission_request_completed)
		fcm_plugin.token_received.connect(_on_token_received)
		fcm_plugin.token_fetch_failed.connect(_on_token_fetch_failed)

		_initialize_firebase_from_file()
	else:
		print("GodotFCM plugin not found. FCM will not be available.")

func _initialize_firebase_from_file():
	var config_path = "res://addons/GodotFCM/google-services.json"
	
	if not FileAccess.file_exists(config_path):
		print("ERROR: google-services.json not found at path: ", config_path)
		return
		
	var file = FileAccess.open(config_path, FileAccess.READ)
	var content_as_string = file.get_as_text()
	file.close()
	
	print("Step 1: Initializing Firebase with config...")
	fcm_plugin.init(content_as_string)

func _on_firebase_initialized():
	print("SUCCESS: Firebase was initialized!")
	print("Step 2: Requesting notification permission...")
	fcm_plugin.requestPermission()

func _on_initialization_failed(error_message: String):
	print("ERROR: Firebase initialization failed: ", error_message)

func _on_permission_request_completed(granted: bool):
	if granted:
		print("SUCCESS: Notification permission granted by user.")
		print("Step 3: Requesting FCM token...")
		fcm_plugin.getToken()
	else:
		print("WARNING: Notification permission was denied...")

func _on_token_received(new_token: String):
	print("SUCCESS: Received FCM Token: ", new_token)
	
	var last_sent_token = _load_last_token()
	
	if new_token != last_sent_token:
		print("Token has changed. Sending new token to the server.")
		_save_token(new_token)
	else:
		print("Token is the same as last time. No update needed.")

func _on_token_fetch_failed(error_message: String):
	print("ERROR: Failed to fetch FCM token: ", error_message)

func _save_token(token: String):
	var file = FileAccess.open(TOKEN_SAVE_PATH, FileAccess.WRITE)
	file.store_string(token)
	file.close()

func _load_last_token() -> String:
	if not FileAccess.file_exists(TOKEN_SAVE_PATH): return ""
	var file = FileAccess.open(TOKEN_SAVE_PATH, FileAccess.READ)
	var token = file.get_as_text()
	file.close()
	return token
