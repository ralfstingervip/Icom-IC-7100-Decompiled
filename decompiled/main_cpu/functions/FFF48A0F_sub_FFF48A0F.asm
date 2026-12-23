; ============================================================================
; Function: sub_FFF48A0F
; Address:  0xFFF48A0F - 0xFFF48A35 (size=38 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2CF00 (sub_FFF2CE54) [Code_Near_Call]
;   <- 0xFFF30C6A (sub_FFF30BDD) [Code_Near_Call]
;   <- 0xFFF54666 (sub_FFF54641) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF48A01 (sub_FFF48A01) [Code_Near_Call]
; ============================================================================

sub_FFF48A0F:
  ; XREF IN: 0xFFF2CF00(Code_Near_Call), 0xFFF30C6A(Code_Near_Call), 0xFFF54666(Code_Near_Call)
  FFF48A0F  39F2FF            bsr.w   sub_FFF48A01  ; XREF OUT: 0xFFF48A01:sub_FFF48A01
  FFF48A12  6101              cmp     #0, r1
  FFF48A14  201B              beq.b   loc_FFF48A2F  ; XREF OUT: 0xFFF48A2F:loc_FFF48A2F
  FFF48A16  FB42AA0B0000      mov.l   #byte_BAA, r4  ; XREF OUT: 0x00000BAA:byte_BAA
  FFF48A1C  5845              movu.b  [r4], r5
  FFF48A1E  755520            cmp     #20h, r5 ; ' '
  FFF48A21  200E              beq.b   loc_FFF48A2F  ; XREF OUT: 0xFFF48A2F:loc_FFF48A2F
  FFF48A23  FB42B30B0000      mov.l   #byte_BB3, r4  ; XREF OUT: 0x00000BB3:byte_BB3
  FFF48A29  5845              movu.b  [r4], r5
  FFF48A2B  755520            cmp     #20h, r5 ; ' '
  FFF48A2E  1C                bne.s   loc_FFF48A32  ; XREF OUT: 0xFFF48A32:loc_FFF48A32
loc_FFF48A2F:
  ; XREF IN: 0xFFF48A14(Code_Near_Jump), 0xFFF48A21(Code_Near_Jump)
  FFF48A2F  6601              mov.l   #0, r1
  FFF48A31  02                rts
loc_FFF48A32:
  ; XREF IN: 0xFFF48A2E(Code_Near_Jump)
  FFF48A32  6611              mov.l   #1, r1
  FFF48A34  02                rts
