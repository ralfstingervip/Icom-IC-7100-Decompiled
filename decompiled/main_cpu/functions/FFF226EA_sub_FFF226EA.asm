; ============================================================================
; Function: sub_FFF226EA
; Address:  0xFFF226EA - 0xFFF226FA (size=16 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF0BDB5 (sub_FFF0BDAD) [Code_Near_Call]
;   <- 0xFFF21A90 (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF226AB (sub_FFF22685) [Code_Near_Call]
;   <- 0xFFF226B1 (sub_FFF226B1) [Code_Near_Call]
;   <- 0xFFF226DE (sub_FFF226B7) [Code_Near_Call]
;   <- 0xFFF226E4 (sub_FFF226E4) [Code_Near_Call]
;   <- 0xFFF22835 (sub_FFF22835) [Code_Near_Call]
;   <- 0xFFF228E5 (sub_FFF228E5) [Code_Near_Call]
;   <- 0xFFF2297B (sub_FFF228EB) [Code_Near_Call]
;   <- 0xFFF229A8 (sub_FFF229A8) [Code_Near_Call]
;   <- 0xFFF41B4E (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41C06 (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF4271D (sub_FFF42629) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3BF6F (sub_FFF3BF6F) [Code_Near_Jump]
; ============================================================================

sub_FFF226EA:
  ; XREF IN: 0xFFF0BDB5(Code_Near_Call), 0xFFF21A90(Code_Near_Call), 0xFFF226AB(Code_Near_Call), 0xFFF226B1(Code_Near_Call), 0xFFF226DE(Code_Near_Call), 0xFFF226E4(Code_Near_Call), 0xFFF22835(Code_Near_Call), 0xFFF228E5(Code_Near_Call), ... (+5)
  FFF226EA  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF226F0  B94D              movu.w  0Ah[r4], r5
  FFF226F2  6175              cmp     #7, r5
  FFF226F4  1D                bne.s   loc_FFF226F9  ; XREF OUT: 0xFFF226F9:loc_FFF226F9
  FFF226F5  047A9801          bra.a   sub_FFF3BF6F  ; XREF OUT: 0xFFF3BF6F:sub_FFF3BF6F
loc_FFF226F9:
  ; XREF IN: 0xFFF226F4(Code_Near_Jump)
  FFF226F9  02                rts
