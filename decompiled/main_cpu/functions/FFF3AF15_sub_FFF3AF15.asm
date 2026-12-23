; ============================================================================
; Function: sub_FFF3AF15
; Address:  0xFFF3AF15 - 0xFFF3AF6F (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35E3B (sub_FFF35D9B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E4E0 (sub_FFF0E4E0) [Code_Near_Call]
; ============================================================================

sub_FFF3AF15:
  ; XREF IN: 0xFFF35E3B(Code_Near_Call)
  FFF3AF15  6E68              pushm   r6-r8
  FFF3AF17  6040              sub     #4, sp
  FFF3AF19  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3AF1F  595330            movu.b  30h[r5], r3
  FFF3AF22  FB42C6CCF8FF      mov.l   #unk_FFF8CCC6, r4  ; XREF OUT: 0xFFF8CCC6:unk_FFF8CCC6
  FFF3AF28  FED345            movu.w  [r3, r4], r5
  FFF3AF2B  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AF31  EF18              mov.l   r1, r8
  FFF3AF33  EC13              mov.l   [r1], r3
  FFF3AF35  B0C9              movu.b  3[r4], r1
  FFF3AF37  6617              mov.l   #1, r7
  FFF3AF39  FF3451            mul     r5, r1, r4
  FFF3AF3C  FF2634            add     r3, r4, r6
  FFF3AF3F  75151E            mul     #1Eh, r5
  FFF3AF42  4356              sub     r5, r6
  FFF3AF44  6106              cmp     #0, r6
  FFF3AF46  291B              blt.b   loc_FFF3AF61  ; XREF OUT: 0xFFF3AF61:loc_FFF3AF61
  FFF3AF48  5B22              movu.b  r2, r2
  FFF3AF4A  E306              mov.l   r6, 4+var_4[sp]
  FFF3AF4C  6102              cmp     #0, r2
  FFF3AF4E  17                beq.s   loc_FFF3AF55  ; XREF OUT: 0xFFF3AF55:loc_FFF3AF55
  FFF3AF4F  EF01              mov.l   sp, r1
  FFF3AF51  058F35FD          bsr.a   sub_FFF0E4E0  ; XREF OUT: 0xFFF0E4E0:sub_FFF0E4E0
loc_FFF3AF55:
  ; XREF IN: 0xFFF3AF4E(Code_Near_Jump)
  FFF3AF55  EC05              mov.l   4+var_4[sp], r5
  FFF3AF57  6105              cmp     #0, r5
  FFF3AF59  2908              blt.b   loc_FFF3AF61  ; XREF OUT: 0xFFF3AF61:loc_FFF3AF61
  FFF3AF5B  76051027          cmp     #2710h, r5
  FFF3AF5F  2207              bgeu.b  loc_FFF3AF66  ; XREF OUT: 0xFFF3AF66:loc_FFF3AF66
loc_FFF3AF61:
  ; XREF IN: 0xFFF3AF46(Code_Near_Jump), 0xFFF3AF59(Code_Near_Jump)
  FFF3AF61  FB6A1027          mov.l   #2710h, r6
  FFF3AF65  0B                bra.s   loc_FFF3AF68  ; XREF OUT: 0xFFF3AF68:loc_FFF3AF68
loc_FFF3AF66:
  ; XREF IN: 0xFFF3AF5F(Code_Near_Jump)
  FFF3AF66  6607              mov.l   #0, r7
loc_FFF3AF68:
  ; XREF IN: 0xFFF3AF65(Code_Near_Jump)
  FFF3AF68  E386              mov.l   r6, [r8]
  FFF3AF6A  EF71              mov.l   r7, r1
  FFF3AF6C  3F6804            rtsd    #10h, r6-r8
