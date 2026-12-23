; ============================================================================
; Function: sub_FFF00BFB
; Address:  0xFFF00BFB - 0xFFF00C2A (size=47 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35D69 (sub_FFF35D55) [Code_Near_Jump]
;   <- 0xFFF430F5 (sub_FFF430E1) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF005E9 (sub_FFF005E9) [Code_Near_Call]
;   -> 0xFFF00A03 (sub_FFF00A03) [Code_Near_Jump]
; ============================================================================

sub_FFF00BFB:
  ; XREF IN: 0xFFF35D69(Code_Near_Jump), 0xFFF430F5(Code_Near_Jump)
  FFF00BFB  DF11              mov.w   r1, r1
  FFF00BFD  6101              cmp     #0, r1
  FFF00BFF  212A              bne.b   loc_FFF00C29  ; XREF OUT: 0xFFF00C29:loc_FFF00C29
  FFF00C01  05E8F9FF          bsr.a   sub_FFF005E9  ; XREF OUT: 0xFFF005E9:sub_FFF005E9
  FFF00C05  FB42B0350100      mov.l   #byte_135B0, r4  ; XREF OUT: 0x000135B0:byte_135B0
  FFF00C0B  5845              movu.b  [r4], r5
  FFF00C0D  6105              cmp     #0, r5
  FFF00C0F  2017              beq.b   loc_FFF00C26  ; XREF OUT: 0xFFF00C26:loc_FFF00C26
  FFF00C11  FB32B1350100      mov.l   #byte_135B1, r3  ; XREF OUT: 0x000135B1:byte_135B1
  FFF00C17  4B53              add     r5, r3
  FFF00C19  7134FF            add     #-1, r3, r4
  FFF00C1C  5845              movu.b  [r4], r5
  FFF00C1E  6105              cmp     #0, r5
  FFF00C20  1E                bne.s   loc_FFF00C26  ; XREF OUT: 0xFFF00C26:loc_FFF00C26
  FFF00C21  6013              sub     #1, r3
  FFF00C23  F83401            mov.b   #1, [r3]
loc_FFF00C26:
  ; XREF IN: 0xFFF00C0F(Code_Near_Jump), 0xFFF00C20(Code_Near_Jump)
  FFF00C26  38DDFD            bra.w   sub_FFF00A03  ; XREF OUT: 0xFFF00A03:sub_FFF00A03
loc_FFF00C29:
  ; XREF IN: 0xFFF00BFF(Code_Near_Jump)
  FFF00C29  02                rts
