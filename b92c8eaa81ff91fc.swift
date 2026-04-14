enum Message {
    case text(String)
    case image(Data, caption: String)
    case audio(URL, duration: TimeInterval)
    case video(URL, thumbnail: Data, duration: TimeInterval)
}
