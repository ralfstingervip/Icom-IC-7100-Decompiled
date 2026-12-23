; ============================================================================
; Function: sub_EE2A
; Address:  0x0000EE2A - 0x0000EE91 (size=103 bytes, chunks=1)
; Callers (2):
;   <- 0x0000EBD8 (sub_EBAF) [Code_Near_Call]
;   <- 0x0000ECE4 (sub_ECCB) [Code_Near_Call]
; ============================================================================

sub_EE2A:
  ; XREF IN: 0x0000EBD8(Code_Near_Call), 0x0000ECE4(Code_Near_Call)
  0000EE2A  224B              mov     T0, AR3
  0000EE2C  AA31002800        mov     *(#word_5000), AR2  ; XREF OUT: 0x00005000:word_5000
  0000EE31  A931002801        mov     *(#word_5002), AR1  ; XREF OUT: 0x00005002:word_5002
  0000EE36  1294A4            cmpu    AR1 < AR2, TC1
  0000EE39  21                || nop
  0000EE3A  046415            bcc     loc_EE52, TC1  ; XREF OUT: 0x0000EE52:loc_EE52
  0000EE3D  12A494            cmpu    AR2 < AR1, TC1
  0000EE40  21                || nop
  0000EE41  3C04              mov     #0, T0
  0000EE43  9EF4              xccpart !TC1
  0000EE45  047447            bcc     locret_EE8F, !TC1  ; XREF OUT: 0x0000EE8F:locret_EE8F
  0000EE48  269A              sub     AR1, AR2
  0000EE4A  7B02004A          add     #200h, AR2, T0
  0000EE4E  6694              bcc     loc_EE5D, T0 != #0  ; XREF OUT: 0x0000EE5D:loc_EE5D
  0000EE50  4A3D              b       locret_EE8F  ; XREF OUT: 0x0000EE8F:locret_EE8F
loc_EE52:
  ; XREF IN: 0x0000EE3A(Code_Near_Jump)
  0000EE52  22A4              mov     AR2, T0
  0000EE54  2694              sub     AR1, T0
  0000EE56  12A094            cmpu    AR2 == AR1, TC1
  0000EE59  21                || nop
  0000EE5A  046432            bcc     locret_EE8F, TC1  ; XREF OUT: 0x0000EE8F:locret_EE8F
loc_EE5D:
  ; XREF IN: 0x0000EE4E(Code_Near_Jump)
  0000EE5D  12B844            cmpu    AR3 >= T0, TC1
  0000EE60  21                || nop
  0000EE61  22B4              mov     AR3, T0
  0000EE63  9EF4              xccpart !TC1
  0000EE65  040422            bcc     loc_EE8A, T0 == #0  ; XREF OUT: 0x0000EE8A:loc_EE8A
  0000EE68  7C0001A4          sub     #1, T0, AR2
  0000EE6C  52AE              mov     AR2, BRC0
  0000EE6E  EC31BE002800      amar    *(#word_5000), XAR3  ; XREF OUT: 0x00005000:word_5000
  0000EE74  4A92              rptblocal loc_EE88  ; XREF OUT: 0x0000EE88:loc_EE88
  0000EE76  7DFFFF19          and     #0FFFFh, AR1, AC1
  0000EE7A  90B0              mov     XAR3, AC0
  0000EE7C  2410              add     AC1, AC0
  0000EE7E  900A              mov     AC0, XAR2
  0000EE80  4019              add     #1, AR1
  0000EE82  7D01FF99          and     #1FFh, AR1, AR1
  0000EE86  AA59              mov     +AR2, AR2
loc_EE88:
  ; XREF IN: 0x0000EE74(Data_Informational)
  0000EE88  CA03              mov     AR2, *AR0+
loc_EE8A:
  ; XREF IN: 0x0000EE65(Code_Near_Jump)
  0000EE8A  C931002801        mov     AR1, *(#word_5002)  ; XREF OUT: 0x00005002:word_5002
locret_EE8F:
  ; XREF IN: 0x0000EE45(Code_Near_Jump), 0x0000EE50(Code_Near_Jump), 0x0000EE5A(Code_Near_Jump)
  0000EE8F  4804              ret
