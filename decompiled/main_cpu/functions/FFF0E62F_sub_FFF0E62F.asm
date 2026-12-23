; ============================================================================
; Function: sub_FFF0E62F
; Address:  0xFFF0E62F - 0xFFF0E697 (size=104 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0E699 (sub_FFF0E697) [Code_Near_Call]
;   <- 0xFFF35E5E (sub_FFF35D9B) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF3F694 (sub_FFF3F694) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF0E5D5 (sub_FFF0E5D5) [Code_Near_Call]
; ============================================================================

sub_FFF0E62F:
  ; XREF IN: 0xFFF0E699(Code_Near_Call), 0xFFF35E5E(Code_Near_Call)
  FFF0E62F  6E68              pushm   r6-r8
  FFF0E631  05631003          bsr.a   sub_FFF3F694  ; XREF OUT: 0xFFF3F694:sub_FFF3F694
  FFF0E635  6618              mov.l   #1, r8
  FFF0E637  6101              cmp     #0, r1
  FFF0E639  2159              bne.b   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
  FFF0E63B  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF0E641  F455              btst    #5, [r5].b
  FFF0E643  214F              bne.b   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
  FFF0E645  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0E64B  B3CD              movu.b  0Fh[r4], r5
  FFF0E64D  64F5              and     #0Fh, r5
  FFF0E64F  6195              cmp     #9, r5
  FFF0E651  2041              beq.b   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
  FFF0E653  05574F03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF0E657  6101              cmp     #0, r1
  FFF0E659  2139              bne.b   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
  FFF0E65B  05551003          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF0E65F  EF16              mov.l   r1, r6
  FFF0E661  05740E03          bsr.a   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF0E665  FB42AFD50000      mov.l   #byte_D5AF, r4  ; XREF OUT: 0x0000D5AF:byte_D5AF
  FFF0E66B  5845              movu.b  [r4], r5
  FFF0E66D  EF17              mov.l   r1, r7
  FFF0E66F  6105              cmp     #0, r5
  FFF0E671  2121              bne.b   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
  FFF0E673  EF61              mov.l   r6, r1
  FFF0E675  3960FF            bsr.w   sub_FFF0E5D5  ; XREF OUT: 0xFFF0E5D5:sub_FFF0E5D5
  FFF0E678  6101              cmp     #0, r1
  FFF0E67A  2118              bne.b   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
  FFF0E67C  6117              cmp     #1, r7
  FFF0E67E  15                beq.s   loc_FFF0E683  ; XREF OUT: 0xFFF0E683:loc_FFF0E683
  FFF0E67F  6127              cmp     #2, r7
  FFF0E681  210F              bne.b   loc_FFF0E690  ; XREF OUT: 0xFFF0E690:loc_FFF0E690
loc_FFF0E683:
  ; XREF IN: 0xFFF0E67E(Code_Near_Jump)
  FFF0E683  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF0E689  B3CD              movu.b  0Fh[r4], r5
  FFF0E68B  64F5              and     #0Fh, r5
  FFF0E68D  6165              cmp     #6, r5
  FFF0E68F  13                beq.s   loc_FFF0E692  ; XREF OUT: 0xFFF0E692:loc_FFF0E692
loc_FFF0E690:
  ; XREF IN: 0xFFF0E681(Code_Near_Jump)
  FFF0E690  6608              mov.l   #0, r8
loc_FFF0E692:
  ; XREF IN: 0xFFF0E639(Code_Near_Jump), 0xFFF0E643(Code_Near_Jump), 0xFFF0E651(Code_Near_Jump), 0xFFF0E659(Code_Near_Jump), 0xFFF0E671(Code_Near_Jump), 0xFFF0E67A(Code_Near_Jump), 0xFFF0E68F(Code_Near_Jump)
  FFF0E692  EF81              mov.l   r8, r1
  FFF0E694  3F6803            rtsd    #0Ch, r6-r8
