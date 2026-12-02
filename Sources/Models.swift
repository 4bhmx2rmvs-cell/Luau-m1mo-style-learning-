import Foundation

struct Lesson: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let icon: String
    let steps: [WorksheetStep]
}

struct WorksheetStep: Identifiable {
    let id = UUID()
    let conceptTitle: String
    let explanation: String
    let prompt: String
    let codePrefix: String
    let codeSuffix: String
    let tokenBank: [String]
    let correctSequence: [String]
    let hint: String
}

let luauCurriculum: [Lesson] = [
    Lesson(
        title: "1. Variables & Locals",
        subtitle: "Store player stats and values",
        icon: "shippingbox.fill",
        steps: [
            WorksheetStep(
                conceptTitle: "Local Variables",
                explanation: "Always declare variables with 'local' in Luau so they run faster.",
                prompt: "Create a local variable named 'walkSpeed' set to 32.",
                codePrefix: "",
                codeSuffix: "\nprint(walkSpeed)",
                tokenBank: ["local", "walkSpeed", "=", "32", "var", "=="],
                correctSequence: ["local", "walkSpeed", "=", "32"],
                hint: "Start with 'local', then the name, '=', and 32."
            ),
            WorksheetStep(
                conceptTitle: "Strings & Concatenation",
                explanation: "Combine two strings in Luau using two dots (..).",
                prompt: "Join the greeting and player name together.",
                codePrefix: "local name = \"Builder\"\nlocal msg = ",
                codeSuffix: "\nprint(msg)",
                tokenBank: ["\"Hello \"", "..", "name", "+", "msg"],
                correctSequence: ["\"Hello \"", "..", "name"],
                hint: "Use '..' instead of '+' to join strings."
            )
        ]
    ),
    Lesson(
        title: "2. Tables & Dictionaries",
        subtitle: "Luau's core data structure",
        icon: "tablecells.fill",
        steps: [
            WorksheetStep(
                conceptTitle: "Creating a Table",
                explanation: "Tables use curly braces { } to store key-value pairs.",
                prompt: "Create a bow table with Damage set to 150.",
                codePrefix: "local bow = ",
                codeSuffix: "\nprint(bow.Damage)",
                tokenBank: ["{", "Damage", "=", "150", "}", "[", "]"],
                correctSequence: ["{", "Damage", "=", "150", "}"],
                hint: "Wrap 'Damage = 150' inside curly braces { }."
            ),
            WorksheetStep(
                conceptTitle: "Inserting into Arrays",
                explanation: "Use table.insert(list, value) to append an item.",
                prompt: "Add \"Seraph\" to the inventory table.",
                codePrefix: "local inv = {\"WoodBow\"}\n",
                codeSuffix: "",
                tokenBank: ["table.insert(", "inv", ",", "\"Seraph\"", ")"],
                correctSequence: ["table.insert(", "inv", ",", "\"Seraph\"", ")"],
                hint: "Pass the table name first, then comma and string."
            )
        ]
    ),
    Lesson(
        title: "3. Events & Workspace",
        subtitle: "Make parts react to players",
        icon: "bolt.fill",
        steps: [
            WorksheetStep(
                conceptTitle: "Connecting Events",
                explanation: "Attach a function to a Roblox event using :Connect().",
                prompt: "Connect 'onTouch' to the part's Touched event.",
                codePrefix: "local part = workspace.Lava\npart.Touched",
                codeSuffix: "",
                tokenBank: [":Connect(", "onTouch", ")", ".Connect(", "Touched"],
                correctSequence: [":Connect(", "onTouch", ")"],
                hint: "Use a colon ':' before Connect."
            ),
            WorksheetStep(
                conceptTitle: "Non-Blocking Delays",
                explanation: "Use task.wait(seconds) to pause a script cleanly.",
                prompt: "Wait 2.5 seconds before resetting the part.",
                codePrefix: "part.Transparency = 1\n",
                codeSuffix: "\npart.Transparency = 0",
                tokenBank: ["task.wait(", "2.5", ")", "sleep(", "wait"],
                correctSequence: ["task.wait(", "2.5", ")"],
                hint: "Use task.wait() with 2.5 inside."
            )
        ]
    )
]
