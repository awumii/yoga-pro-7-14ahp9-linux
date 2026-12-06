DefinitionBlock ("", "SSDT", 2, "AWUMII", "PLUTON", 0x00000001)
{
    Scope (\_SB)
    {
        Device (TPM0)
        {
            Name (_HID, "MSFT0101")
            Name (_CID, "MSFT0101")
            Name (_STR, Unicode ("Microsoft Pluton TPM 2.0"))
            Name (_UID, 0x01)

            Method (_STA, 0, NotSerialized)
            {
                Return (0x0F)
            }

            Name (_CRS, ResourceTemplate ()
            {
                Memory32Fixed (ReadWrite,
                    0xC0500000,         // MMIO CRB (Control + Cmd + Rsp)
                    0x00010000,         // 64 KB (0xc0500040, 0xc0508000)
                    )
            })
        }
    }
}
