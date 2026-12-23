; ============================================================================
; Function: sub_FFF39F4C
; Address:  0xFFF39F4C - 0xFFF39FB2 (size=102 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BCF0 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3A919 (sub_FFF3A919) [Code_Near_Call]
;   -> 0xFFF3A10F (sub_FFF3A10F) [Code_Near_Jump]
;   -> 0xFFF3A11E (sub_FFF3A11E) [Code_Near_Jump]
; ============================================================================

sub_FFF39F4C:
  ; XREF IN: 0xFFF1BCF0(Code_Near_Call)
  FFF39F4C  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39F52  6613              mov.l   #1, r3
  FFF39F54  F55732            btst    #7, 32h[r5].b
  FFF39F57  1F                bne.s   loc_FFF39F5E  ; XREF OUT: 0xFFF39F5E:loc_FFF39F5E
  FFF39F58  F55232            btst    #2, 32h[r5].b
  FFF39F5B  1B                bne.s   loc_FFF39F5E  ; XREF OUT: 0xFFF39F5E:loc_FFF39F5E
  FFF39F5C  6603              mov.l   #0, r3
loc_FFF39F5E:
  ; XREF IN: 0xFFF39F57(Code_Near_Jump), 0xFFF39F5B(Code_Near_Jump)
  FFF39F5E  FB52C0D50000      mov.l   #byte_D5C0, r5  ; XREF OUT: 0x0000D5C0:byte_D5C0
  FFF39F64  C353              mov.b   r3, [r5]
  FFF39F66  6604              mov.l   #0, r4
  FFF39F68  FB521DD90000      mov.l   #byte_D91D, r5  ; XREF OUT: 0x0000D91D:byte_D91D
  FFF39F6E  C354              mov.b   r4, [r5]
  FFF39F70  FB521ED90000      mov.l   #byte_D91E, r5  ; XREF OUT: 0x0000D91E:byte_D91E
  FFF39F76  C354              mov.b   r4, [r5]
  FFF39F78  FB421FD90000      mov.l   #byte_D91F, r4  ; XREF OUT: 0x0000D91F:byte_D91F
  FFF39F7E  F04F              bclr    #7, [r4].b
  FFF39F80  FB5288080000      mov.l   #byte_888, r5  ; XREF OUT: 0x00000888:byte_888
  FFF39F86  3D5700            mov.w   #0, 0Eh[r5]
  FFF39F89  3C5801            mov.b   #1, 8[r5]
  FFF39F8C  398D09            bsr.w   sub_FFF3A919  ; XREF OUT: 0xFFF3A919:sub_FFF3A919
  FFF39F8F  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF39F95  F55732            btst    #7, 32h[r5].b
  FFF39F98  2019              beq.b   loc_FFF39FB1  ; XREF OUT: 0xFFF39FB1:loc_FFF39FB1
  FFF39F9A  595432            movu.b  32h[r5], r4
  FFF39F9D  6D94              shll    #19h, r4
  FFF39F9F  69C4              shlr    #1Ch, r4
  FFF39FA1  6434              and     #3, r4
  FFF39FA3  6114              cmp     #1, r4
  FFF39FA5  1C                bne.s   loc_FFF39FA9  ; XREF OUT: 0xFFF39FA9:loc_FFF39FA9
  FFF39FA6  386901            bra.w   sub_FFF3A10F  ; XREF OUT: 0xFFF3A10F:sub_FFF3A10F
loc_FFF39FA9:
  ; XREF IN: 0xFFF39FA5(Code_Near_Jump)
  FFF39FA9  6104              cmp     #0, r4
  FFF39FAB  1E                bne.s   loc_FFF39FB1  ; XREF OUT: 0xFFF39FB1:loc_FFF39FB1
  FFF39FAC  6611              mov.l   #1, r1
  FFF39FAE  387001            bra.w   sub_FFF3A11E  ; XREF OUT: 0xFFF3A11E:sub_FFF3A11E
loc_FFF39FB1:
  ; XREF IN: 0xFFF39F98(Code_Near_Jump), 0xFFF39FAB(Code_Near_Jump)
  FFF39FB1  02                rts
