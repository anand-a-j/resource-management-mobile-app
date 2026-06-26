class ErrorMessages {
  static String get(String? code) {
    switch (code) {
      case "NO_INTERNET":
        return "No internet connection. Please check your network and try again.";

      case "CONNECTION_TIMEOUT":
        return "The request took too long to connect. Please try again.";

      case "REQUEST_TIMEOUT":
        return "The request timed out. Please try again.";

      case "RESPONSE_TIMEOUT":
        return "The server is taking longer than expected to respond.";

      case "REQUEST_CANCELLED":
        return "Request was cancelled.";

      case "NETWORK_ERROR":
        return "Unable to connect to the server. Please try again later.";

      case "SERVER_ERROR":
        return "Something went wrong on our side. Please try again later.";

      case "UNKNOWN_SERVER_ERROR":
        return "An unexpected server error occurred.";

      case "UNAUTHORIZED":
        return "Your session has expired. Please sign in again.";

      case "FORBIDDEN":
        return "You do not have permission to perform this action.";

      case "NOT_FOUND":
        return "The requested information could not be found.";

      case "VALIDATION_ERROR":
        return "Please review the information entered and try again.";

      case "TOO_MANY_REQUESTS":
        return "Too many requests. Please wait a moment and try again.";

      case "UNEXPECTED_ERROR":
        return "Something unexpected happened. Please try again.";

      default:
        return "Something went wrong. Please try again.";
    }
  }
}
