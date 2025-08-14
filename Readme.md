# CTF Challenge: Network Reconnaissance

Welcome to this Capture the Flag (CTF) challenge! Your mission is to discover 5 hidden flags using network reconnaissance techniques, primarily with **nmap**.

## Challenge Overview

You have been given access to a target system that contains 5 hidden flags. Each flag follows the format `flag{...}` and can be discovered using different network scanning and enumeration techniques.

## Your Target

- **Target IP**: `<provided_by_admin>`
- **Challenge Type**: Network Reconnaissance
- **Primary Tool**: nmap (but feel free to use other tools as needed)

## Flags to Find

There are **5 flags** total. Here are some hints to get you started:

### 🎯 Flag Hints

1. **The Welcoming Banner** - Sometimes services are very eager to greet you immediately
2. **The Anonymous Share** - Not all file sharing requires authentication
3. **The Hidden Web** - Web servers don't always run on standard ports
4. **The System Identity** - Every machine has a name and fingerprint
5. **The Secret Knock** - Some doors only open when you knock in the right sequence

## Getting Started

### Basic Reconnaissance Commands

Start with these fundamental nmap scans:

```bash
# Basic port scan
nmap <target_ip>

# Service version detection
nmap -sV <target_ip>

# Full port range scan
nmap -p- <target_ip>

# OS detection
nmap -O <target_ip>

# Aggressive scan (combines multiple techniques)
nmap -A <target_ip>
```

### Advanced Techniques

Some flags may require more specialized approaches:

```bash
# Script scanning for specific services
nmap --script <script_name> -p <port> <target_ip>

# Custom port ranges
nmap -p <port_range> <target_ip>

# Different scan techniques
nmap -sS <target_ip>  # SYN scan
nmap -sU <target_ip>  # UDP scan
```

## Tools You Might Need

While nmap is your primary tool, you might also find these useful:

- **netcat (nc)** - For direct connections to services
- **curl/wget** - For web-based discoveries
- **ftp client** - For file transfer protocol interactions
- **ssh client** - For secure shell connections
- **telnet** - For raw TCP connections

## Submission Format

When you find a flag, it will be in this format:
```
flag{descriptive_text_here}
```

Keep track of all flags you discover!

## Challenge Rules

1. **No brute forcing** - Focus on reconnaissance, not password attacks
2. **Use ethical hacking practices** - Only scan the provided target
3. **Document your methodology** - Keep notes on how you found each flag
4. **Time limit**: Check with your administrator for any time constraints

## Troubleshooting

### If you're stuck:

1. **Think about different service types** - Web, FTP, SSH, custom services
2. **Consider non-standard ports** - Not everything runs on well-known ports
3. **Read nmap output carefully** - Sometimes the answer is right there
4. **Try different nmap scripts** - Use `nmap --script-help <script>` for documentation
5. **Think about the hints** - Each hint corresponds to a specific technique

### Common Issues:

- **No ports showing as open**: Try different scan types (`-sS`, `-sT`, `-sU`)
- **Services not responding**: Check if the target is actually reachable with `ping`
- **Permission errors**: Some scans require root privileges (`sudo`)

## Learning Resources

If you need help with nmap techniques:

- [Nmap Official Documentation](https://nmap.org/docs.html)
- [Nmap Scripting Engine (NSE)](https://nmap.org/nsedoc/)
- Use `nmap --help` or `man nmap` for quick reference

## Support

If you encounter technical issues (not hints about solving the challenges):
- Contact your CTF administrator
- Provide specific error messages or unexpected behavior

---

**Good luck, and happy hacking!** 🚀

Remember: The goal is to learn network reconnaissance techniques. Take your time to understand what each tool and technique reveals about the target system.
