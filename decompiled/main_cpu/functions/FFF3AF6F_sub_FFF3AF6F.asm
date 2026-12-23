; ============================================================================
; Function: sub_FFF3AF6F
; Address:  0xFFF3AF6F - 0xFFF3AFB0 (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35E29 (sub_FFF35D9B) [Code_Near_Call]
;   <- 0xFFF36179 (sub_FFF35D6D) [Code_Near_Call]
; ============================================================================

sub_FFF3AF6F:
  ; XREF IN: 0xFFF35E29(Code_Near_Call), 0xFFF36179(Code_Near_Call)
  FFF3AF6F  FB52AC080000      mov.l   #byte_8AC, r5  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AF75  A8DA              mov.l   0Ch[r5], r2
  FFF3AF77  7502FF            cmp     #-1, r2
  FFF3AF7A  2035              beq.b   loc_FFF3AFAF  ; XREF OUT: 0xFFF3AFAF:loc_FFF3AFAF
  FFF3AF7C  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AF82  595330            movu.b  30h[r5], r3
  FFF3AF85  FB42C6CCF8FF      mov.l   #unk_FFF8CCC6, r4  ; XREF OUT: 0xFFF8CCC6:unk_FFF8CCC6
  FFF3AF8B  FED345            movu.w  [r3, r4], r5
  FFF3AF8E  76058813          cmp     #1388h, r5
  FFF3AF92  221D              bgeu.b  loc_FFF3AFAF  ; XREF OUT: 0xFFF3AFAF:loc_FFF3AFAF
  FFF3AF94  EF54              mov.l   r5, r4
  FFF3AF96  75141E            mul     #1Eh, r4
  FFF3AF99  FF0542            sub     r4, r2, r5
  FFF3AF9C  FF2324            add     r2, r4, r3
  FFF3AF9F  6105              cmp     #0, r5
  FFF3AFA1  2804              bge.b   loc_FFF3AFA5  ; XREF OUT: 0xFFF3AFA5:loc_FFF3AFA5
  FFF3AFA3  6605              mov.l   #0, r5
loc_FFF3AFA5:
  ; XREF IN: 0xFFF3AFA1(Code_Near_Jump)
  FFF3AFA5  4751              cmp     r5, r1
  FFF3AFA7  2308              bltu.b  loc_FFF3AFAF  ; XREF OUT: 0xFFF3AFAF:loc_FFF3AFAF
  FFF3AFA9  4731              cmp     r3, r1
  FFF3AFAB  2404              bgtu.b  loc_FFF3AFAF  ; XREF OUT: 0xFFF3AFAF:loc_FFF3AFAF
  FFF3AFAD  EF21              mov.l   r2, r1
loc_FFF3AFAF:
  ; XREF IN: 0xFFF3AF7A(Code_Near_Jump), 0xFFF3AF92(Code_Near_Jump), 0xFFF3AFA7(Code_Near_Jump), 0xFFF3AFAB(Code_Near_Jump)
  FFF3AFAF  02                rts
