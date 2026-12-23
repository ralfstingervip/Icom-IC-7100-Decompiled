; ============================================================================
; Function: sub_FFF1C383
; Address:  0xFFF1C383 - 0xFFF1C3DE (size=91 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B97A (sub_FFF1B771) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
; ============================================================================

sub_FFF1C383:
  ; XREF IN: 0xFFF1B97A(Code_Near_Call)
  FFF1C383  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF1C389  5845              movu.b  [r4], r5
  FFF1C38B  FB32F5AA0000      mov.l   #byte_AAF5, r3  ; XREF OUT: 0x0000AAF5:byte_AAF5
  FFF1C391  F83400            mov.b   #0, [r3]
  FFF1C394  6105              cmp     #0, r5
  FFF1C396  2047              beq.b   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C398  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C39E  5845              movu.b  [r4], r5
  FFF1C3A0  6105              cmp     #0, r5
  FFF1C3A2  213B              bne.b   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C3A4  05D9FDFE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C3A8  6101              cmp     #0, r1
  FFF1C3AA  2133              bne.b   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C3AC  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF1C3B2  5845              movu.b  [r4], r5
  FFF1C3B4  6115              cmp     #1, r5
  FFF1C3B6  2127              bne.b   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C3B8  FB42B6B50000      mov.l   #byte_B5B6, r4  ; XREF OUT: 0x0000B5B6:byte_B5B6
  FFF1C3BE  714501            add     #1, r4, r5
  FFF1C3C1  F454              btst    #4, [r5].b
  FFF1C3C3  201A              beq.b   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C3C5  6224              add     #2, r4
  FFF1C3C7  F445              btst    #5, [r4].b
  FFF1C3C9  2014              beq.b   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C3CB  FB5E01C008        mov.l   #byte_8C001, r5  ; XREF OUT: 0x0008C001:byte_8C001
  FFF1C3D0  F55240            btst    #2, 40h[r5].b
  FFF1C3D3  1A                bne.s   loc_FFF1C3DD  ; XREF OUT: 0xFFF1C3DD:loc_FFF1C3DD
  FFF1C3D4  FB32F5AA0000      mov.l   #byte_AAF5, r3  ; XREF OUT: 0x0000AAF5:byte_AAF5
  FFF1C3DA  F83401            mov.b   #1, [r3]
loc_FFF1C3DD:
  ; XREF IN: 0xFFF1C396(Code_Near_Jump), 0xFFF1C3A2(Code_Near_Jump), 0xFFF1C3AA(Code_Near_Jump), 0xFFF1C3B6(Code_Near_Jump), 0xFFF1C3C3(Code_Near_Jump), 0xFFF1C3C9(Code_Near_Jump), 0xFFF1C3D3(Code_Near_Jump)
  FFF1C3DD  02                rts
