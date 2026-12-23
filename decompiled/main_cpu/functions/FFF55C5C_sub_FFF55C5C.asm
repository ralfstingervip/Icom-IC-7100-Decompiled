; ============================================================================
; Function: sub_FFF55C5C
; Address:  0xFFF55C5C - 0xFFF55CB0 (size=84 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF550A8 (sub_FFF5509B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF5589B (sub_FFF5589B) [Code_Near_Call]
;   -> 0xFFF55CB0 (sub_FFF55CB0) [Code_Near_Call]
; ============================================================================

sub_FFF55C5C:
  ; XREF IN: 0xFFF550A8(Code_Near_Call)
  FFF55C5C  6E6A              pushm   r6-r10
  FFF55C5E  EF1A              mov.l   r1, r10
  FFF55C60  EF29              mov.l   r2, r9
  FFF55C62  3939FC            bsr.w   sub_FFF5589B  ; XREF OUT: 0xFFF5589B:sub_FFF5589B
  FFF55C65  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55C6B  5845              movu.b  [r4], r5
  FFF55C6D  6607              mov.l   #0, r7
  FFF55C6F  6161              cmp     #6, r1
  FFF55C71  FCDB60            sceq.l  r6
  FFF55C74  6115              cmp     #1, r5
  FFF55C76  1E                bne.s   loc_FFF55C7C  ; XREF OUT: 0xFFF55C7C:loc_FFF55C7C
  FFF55C77  6617              mov.l   #1, r7
  FFF55C79  F8A400            mov.b   #0, [r10]
loc_FFF55C7C:
  ; XREF IN: 0xFFF55C76(Code_Near_Jump)
  FFF55C7C  6608              mov.l   #0, r8
  FFF55C7E  5B99              movu.b  r9, r9
loc_FFF55C80:
  ; XREF IN: 0xFFF55CA3(Code_Near_Jump)
  FFF55C80  6106              cmp     #0, r6
  FFF55C82  11                beq.s   loc_FFF55C8B  ; XREF OUT: 0xFFF55C8B:loc_FFF55C8B
  FFF55C83  EF81              mov.l   r8, r1
  FFF55C85  392B00            bsr.w   sub_FFF55CB0  ; XREF OUT: 0xFFF55CB0:sub_FFF55CB0
  FFF55C88  6101              cmp     #0, r1
  FFF55C8A  1E                bne.s   loc_FFF55C90  ; XREF OUT: 0xFFF55C90:loc_FFF55C90
loc_FFF55C8B:
  ; XREF IN: 0xFFF55C82(Code_Near_Jump)
  FFF55C8B  FE07A8            mov.b   r8, [r7, r10]
loc_FFF55C8E:
  ; XREF IN: 0xFFF55CAB(Code_Near_Jump)
  FFF55C8E  6217              add     #1, r7
loc_FFF55C90:
  ; XREF IN: 0xFFF55C8A(Code_Near_Jump)
  FFF55C90  6218              add     #1, r8
  FFF55C92  5B77              movu.b  r7, r7
  FFF55C94  5B88              movu.b  r8, r8
  FFF55C96  6147              cmp     #4, r7
  FFF55C98  2908              blt.b   loc_FFF55CA0  ; XREF OUT: 0xFFF55CA0:loc_FFF55CA0
  FFF55C9A  6607              mov.l   #0, r7
  FFF55C9C  4798              cmp     r9, r8
  FFF55C9E  2A0F              bgt.b   loc_FFF55CAD  ; XREF OUT: 0xFFF55CAD:loc_FFF55CAD
loc_FFF55CA0:
  ; XREF IN: 0xFFF55C98(Code_Near_Jump)
  FFF55CA0  75581B            cmp     #1Bh, r8
  FFF55CA3  29DD              blt.b   loc_FFF55C80  ; XREF OUT: 0xFFF55C80:loc_FFF55C80
  FFF55CA5  7545FF            mov.l   #-1, r5
  FFF55CA8  FE07A5            mov.b   r5, [r7, r10]
  FFF55CAB  2EE3              bra.b   loc_FFF55C8E  ; XREF OUT: 0xFFF55C8E:loc_FFF55C8E
loc_FFF55CAD:
  ; XREF IN: 0xFFF55C9E(Code_Near_Jump)
  FFF55CAD  3F6A05            rtsd    #14h, r6-r10
