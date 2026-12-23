; ============================================================================
; Function: sub_FFF166C2
; Address:  0xFFF166C2 - 0xFFF1671C (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF24229 (sub_FFF24229) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF167D7 (sub_FFF167D7) [Code_Near_Call]
;   -> 0xFFF16649 (sub_FFF16649) [Code_Near_Call]
;   -> 0xFFF15F59 (sub_FFF15F59) [Code_Near_Call]
;   -> 0xFFF15D58 (sub_FFF15D58) [Code_Near_Call]
; ============================================================================

sub_FFF166C2:
  ; XREF IN: 0xFFF24229(Code_Near_Call)
  FFF166C2  6E67              pushm   r6-r7
  FFF166C4  6040              sub     #4, sp
  FFF166C6  FB72E8050000      mov.l   #byte_5E8, r7  ; XREF OUT: 0x000005E8:byte_5E8
  FFF166CC  B5F3              movu.b  16h[r7], r3
  FFF166CE  FB42FA050000      mov.l   #byte_5FA, r4  ; XREF OUT: 0x000005FA:byte_5FA
  FFF166D4  FEC345            movu.b  [r3, r4], r5
  FFF166D7  6616              mov.l   #1, r6
  FFF166D9  755520            cmp     #20h, r5 ; ' '
  FFF166DC  203B              beq.b   loc_FFF16717  ; XREF OUT: 0xFFF16717:loc_FFF16717
  FFF166DE  6133              cmp     #3, r3
  FFF166E0  10                beq.s   loc_FFF166E8  ; XREF OUT: 0xFFF166E8:loc_FFF166E8
  FFF166E1  39F600            bsr.w   sub_FFF167D7  ; XREF OUT: 0xFFF167D7:sub_FFF167D7
  FFF166E4  6606              mov.l   #0, r6
  FFF166E6  2E31              bra.b   loc_FFF16717  ; XREF OUT: 0xFFF16717:loc_FFF16717
loc_FFF166E8:
  ; XREF IN: 0xFFF166E0(Code_Near_Jump)
  FFF166E8  5845              movu.b  [r4], r5
  FFF166EA  EF01              mov.l   sp, r1
  FFF166EC  63A5              mul     #0Ah, r5
  FFF166EE  494501            add     1[r4], r5
  FFF166F1  C305              mov.b   r5, 4+var_4[sp]
  FFF166F3  B0C5              movu.b  2[r4], r5
  FFF166F5  63A5              mul     #0Ah, r5
  FFF166F7  494503            add     3[r4], r5
  FFF166FA  800D              mov.b   r5, 4+var_3[sp]
  FFF166FC  394DFF            bsr.w   sub_FFF16649  ; XREF OUT: 0xFFF16649:sub_FFF16649
  FFF166FF  6101              cmp     #0, r1
  FFF16701  2116              bne.b   loc_FFF16717  ; XREF OUT: 0xFFF16717:loc_FFF16717
  FFF16703  6612              mov.l   #1, r2
  FFF16705  85FA              mov.b   r2, 17h[r7]
  FFF16707  EF01              mov.l   sp, r1
  FFF16709  3950F8            bsr.w   sub_FFF15F59  ; XREF OUT: 0xFFF15F59:sub_FFF15F59
  FFF1670C  711600            add     #0, r1, r6
  FFF1670F  18                bne.s   loc_FFF16717  ; XREF OUT: 0xFFF16717:loc_FFF16717
  FFF16710  6601              mov.l   #0, r1
  FFF16712  C371              mov.b   r1, [r7]
  FFF16714  3944F6            bsr.w   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
loc_FFF16717:
  ; XREF IN: 0xFFF166DC(Code_Near_Jump), 0xFFF166E6(Code_Near_Jump), 0xFFF16701(Code_Near_Jump), 0xFFF1670F(Code_Near_Jump)
  FFF16717  EF61              mov.l   r6, r1
  FFF16719  3F6703            rtsd    #0Ch, r6-r7
