; ============================================================================
; Function: sub_FFF0A61C
; Address:  0xFFF0A61C - 0xFFF0A686 (size=106 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0A5E1 (sub_FFF0A5E1) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0785E (sub_FFF07847) [Code_Near_Call]
; ============================================================================

sub_FFF0A61C:
  ; XREF IN: 0xFFF7DD54(Data_Offset)
  FFF0A61C  6E68              pushm   r6-r8
  FFF0A61E  FB82C3890000      mov.l   #byte_89C3, r8  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A624  598502            movu.b  2[r8], r5
  FFF0A627  EF17              mov.l   r1, r7
  FFF0A629  6626              mov.l   #2, r6
  FFF0A62B  6115              cmp     #1, r5
  FFF0A62D  2A54              bgt.b   loc_FFF0A681  ; XREF OUT: 0xFFF0A681:loc_FFF0A681
  FFF0A62F  39B2FF            bsr.w   sub_FFF0A5E1  ; XREF OUT: 0xFFF0A5E1:sub_FFF0A5E1
  FFF0A632  6101              cmp     #0, r1
  FFF0A634  10                beq.s   loc_FFF0A63C  ; XREF OUT: 0xFFF0A63C:loc_FFF0A63C
  FFF0A635  598502            movu.b  2[r8], r5
  FFF0A638  6115              cmp     #1, r5
  FFF0A63A  2047              beq.b   loc_FFF0A681  ; XREF OUT: 0xFFF0A681:loc_FFF0A681
loc_FFF0A63C:
  ; XREF IN: 0xFFF0A634(Code_Near_Jump)
  FFF0A63C  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF0A642  C18402            mov.b   2[r8], [r4]
  FFF0A645  6017              sub     #1, r7
  FFF0A647  05CB4303          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0A64B  5B77              movu.b  r7, r7
  FFF0A64D  718502            add     #2, r8, r5
  FFF0A650  718403            add     #3, r8, r4
  FFF0A653  EF73              mov.l   r7, r3
  FFF0A655  4745              cmp     r4, r5
  FFF0A657  2A0A              bgt.b   loc_FFF0A661  ; XREF OUT: 0xFFF0A661:loc_FFF0A661
  FFF0A659  EF51              mov.l   r5, r1
  FFF0A65B  EF42              mov.l   r4, r2
  FFF0A65D  7F8F              smovf
  FFF0A65F  2E0E              bra.b   loc_FFF0A66D  ; XREF OUT: 0xFFF0A66D:loc_FFF0A66D
loc_FFF0A661:
  ; XREF IN: 0xFFF0A657(Code_Near_Jump)
  FFF0A661  FF2153            add     r5, r3, r1
  FFF0A664  FF2243            add     r4, r3, r2
  FFF0A667  6011              sub     #1, r1
  FFF0A669  6012              sub     #1, r2
  FFF0A66B  7F8B              smovb
loc_FFF0A66D:
  ; XREF IN: 0xFFF0A65F(Code_Near_Jump)
  FFF0A66D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0A673  F457              btst    #7, [r5].b
  FFF0A675  FCDB22            scgeu.l r2
  FFF0A678  6623              mov.l   #2, r3
  FFF0A67A  EF71              mov.l   r7, r1
  FFF0A67C  39E2D1            bsr.w   loc_FFF0785E  ; XREF OUT: 0xFFF0785E:loc_FFF0785E
  FFF0A67F  EF16              mov.l   r1, r6
loc_FFF0A681:
  ; XREF IN: 0xFFF0A62D(Code_Near_Jump), 0xFFF0A63A(Code_Near_Jump)
  FFF0A681  EF61              mov.l   r6, r1
  FFF0A683  3F6803            rtsd    #0Ch, r6-r8
