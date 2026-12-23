; ============================================================================
; Function: sub_FFF40A69
; Address:  0xFFF40A69 - 0xFFF40A98 (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40AEF (sub_FFF40A98) [Code_Near_Call]
; ============================================================================

sub_FFF40A69:
  ; XREF IN: 0xFFF40AEF(Code_Near_Call)
  FFF40A69  FBF2340A0000      mov.l   #byte_A34, r15  ; XREF OUT: 0x00000A34:byte_A34
  FFF40A6F  59F2C7            movu.b  0C7h[r15], r2
  FFF40A72  72F38A00          add     #8Ah, r15, r3
  FFF40A76  EF24              mov.l   r2, r4
loc_FFF40A78:
  ; XREF IN: 0xFFF40A8D(Code_Near_Jump)
  FFF40A78  6214              add     #1, r4
  FFF40A7A  5B44              movu.b  r4, r4
  FFF40A7C  755417            cmp     #17h, r4
  FFF40A7F  2904              blt.b   loc_FFF40A83  ; XREF OUT: 0xFFF40A83:loc_FFF40A83
  FFF40A81  6604              mov.l   #0, r4
loc_FFF40A83:
  ; XREF IN: 0xFFF40A7F(Code_Near_Jump)
  FFF40A83  FED435            movu.w  [r4, r3], r5
  FFF40A86  DF11              mov.w   r1, r1
  FFF40A88  4751              cmp     r5, r1
  FFF40A8A  10                beq.s   loc_FFF40A92  ; XREF OUT: 0xFFF40A92:loc_FFF40A92
  FFF40A8B  4724              cmp     r2, r4
  FFF40A8D  21EB              bne.b   loc_FFF40A78  ; XREF OUT: 0xFFF40A78:loc_FFF40A78
  FFF40A8F  6601              mov.l   #0, r1
  FFF40A91  02                rts
loc_FFF40A92:
  ; XREF IN: 0xFFF40A8A(Code_Near_Jump)
  FFF40A92  C7F4C7            mov.b   r4, 0C7h[r15]
  FFF40A95  6611              mov.l   #1, r1
  FFF40A97  02                rts
