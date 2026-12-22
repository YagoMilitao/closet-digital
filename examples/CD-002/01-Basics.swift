@main
struct Basics {
    static func describeCode(_ code: String?) {
        guard let code else {
            print("Missing code")
            return
        }
        print("Code: \(code)")
    }

    static func main() {
        let name = "T-shirt"
        let brand: String? = nil
        var size = "S"
        size = "M"
        print(name, brand ?? "Unknown brand", size)

        describeCode(nil)
        let code: String? = "TS-01"
        if let code {
            print("Prefix:", code.prefix(2))
        }
        describeCode(code)
    }
}
