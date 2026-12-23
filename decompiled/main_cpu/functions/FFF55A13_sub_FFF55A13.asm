; ============================================================================
; Function: sub_FFF55A13
; Address:  0xFFF55A13 - 0xFFF55A86 (size=115 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF55A88 (sub_FFF55A86) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55CB0 (sub_FFF55CB0) [Code_Near_Call]
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Call]
; ============================================================================

sub_FFF55A13:
  ; XREF IN: 0xFFF55A88(Code_Near_Call)
  FFF55A13  6E69              pushm   r6-r9
  FFF55A15  FB721AF20000      mov.l   #byte_F21A, r7  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55A1B  3C7500            mov.b   #0, 5[r7]
  FFF55A1E  397DFE            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55A21  6111              cmp     #1, r1
  FFF55A23  1E                bne.s   loc_FFF55A29  ; XREF OUT: 0xFFF55A29:loc_FFF55A29
  FFF55A24  3C751B            mov.b   #1Bh, 5[r7]
  FFF55A27  2E19              bra.b   loc_FFF55A40  ; XREF OUT: 0xFFF55A40:loc_FFF55A40
loc_FFF55A29:
  ; XREF IN: 0xFFF55A23(Code_Near_Jump)
  FFF55A29  6606              mov.l   #0, r6
loc_FFF55A2B:
  ; XREF IN: 0xFFF55A3E(Code_Near_Jump)
  FFF55A2B  EF61              mov.l   r6, r1
  FFF55A2D  398302            bsr.w   sub_FFF55CB0  ; XREF OUT: 0xFFF55CB0:sub_FFF55CB0
  FFF55A30  6101              cmp     #0, r1
  FFF55A32  1F                bne.s   loc_FFF55A39  ; XREF OUT: 0xFFF55A39:loc_FFF55A39
  FFF55A33  B17D              movu.b  5[r7], r5
  FFF55A35  6215              add     #1, r5
  FFF55A37  817D              mov.b   r5, 5[r7]
loc_FFF55A39:
  ; XREF IN: 0xFFF55A32(Code_Near_Jump)
  FFF55A39  6216              add     #1, r6
  FFF55A3B  75561B            cmp     #1Bh, r6
  FFF55A3E  29ED              blt.b   loc_FFF55A2B  ; XREF OUT: 0xFFF55A2B:loc_FFF55A2B
loc_FFF55A40:
  ; XREF IN: 0xFFF55A27(Code_Near_Jump)
  FFF55A40  6649              mov.l   #4, r9
  FFF55A42  FB6278F20000      mov.l   #byte_F278, r6  ; XREF OUT: 0x0000F278:byte_F278
  FFF55A48  6608              mov.l   #0, r8
  FFF55A4A  FB7220F20000      mov.l   #byte_F220, r7  ; XREF OUT: 0x0000F220:byte_F220
loc_FFF55A50:
  ; XREF IN: 0xFFF55A81(Code_Near_Jump)
  FFF55A50  FB521AF20000      mov.l   #byte_F21A, r5  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55A56  4B85              add     r8, r5
  FFF55A58  595462            movu.b  62h[r5], r4
  FFF55A5B  7554FF            cmp     #-1, r4
  FFF55A5E  2017              beq.b   loc_FFF55A75  ; XREF OUT: 0xFFF55A75:loc_FFF55A75
  FFF55A60  EF71              mov.l   r7, r1
  FFF55A62  6114              cmp     #1, r4
  FFF55A64  280B              bge.b   loc_FFF55A6F  ; XREF OUT: 0xFFF55A6F:loc_FFF55A6F
  FFF55A66  754310            mov.l   #10h, r3
  FFF55A69  754220            mov.l   #20h, r2 ; ' '
  FFF55A6C  7F88              sstr.b
  FFF55A6E  0F                bra.s   loc_FFF55A75  ; XREF OUT: 0xFFF55A75:loc_FFF55A75
loc_FFF55A6F:
  ; XREF IN: 0xFFF55A64(Code_Near_Jump)
  FFF55A6F  EF42              mov.l   r4, r2
  FFF55A71  054E6100          bsr.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
loc_FFF55A75:
  ; XREF IN: 0xFFF55A5E(Code_Near_Jump), 0xFFF55A6E(Code_Near_Jump)
  FFF55A75  660F              mov.l   #0, r15
  FFF55A77  FD206F            mov.b   r15, [r6+]
  FFF55A7A  6218              add     #1, r8
  FFF55A7C  717710            add     #10h, r7, r7
  FFF55A7F  6019              sub     #1, r9
  FFF55A81  21CF              bne.b   loc_FFF55A50  ; XREF OUT: 0xFFF55A50:loc_FFF55A50
  FFF55A83  3F6904            rtsd    #10h, r6-r9
