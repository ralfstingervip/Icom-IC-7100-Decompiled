; ============================================================================
; Function: sub_FFF576AD
; Address:  0xFFF576AD - 0xFFF5772B (size=126 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF57F91 (sub_FFF57EA9) [Code_Near_Call]
;   <- 0xFFF591CC (sub_FFF59139) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF57435 (sub_FFF57435) [Code_Near_Call]
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
;   -> 0xFFF58F53 (sub_FFF58F53) [Code_Near_Call]
;   -> 0xFFF57144 (sub_FFF57144) [Code_Near_Call]
;   -> 0xFFF57443 (sub_FFF57443) [Code_Near_Call]
;   -> 0xFFF57405 (sub_FFF57405) [Code_Near_Call]
;   -> 0xFFF57411 (sub_FFF57411) [Code_Near_Call]
;   -> 0xFFF57469 (sub_FFF57469) [Code_Near_Call]
; ============================================================================

sub_FFF576AD:
  ; XREF IN: 0xFFF57F91(Code_Near_Call), 0xFFF591CC(Code_Near_Call)
  FFF576AD  6E68              pushm   r6-r8
  FFF576AF  6080              sub     #8, sp
  FFF576B1  FB5238430000      mov.l   #byte_4338, r5  ; XREF OUT: 0x00004338:byte_4338
  FFF576B7  5C57              movu.w  [r5], r7
  FFF576B9  5D5801            movu.w  2[r5], r8
  FFF576BC  3979FD            bsr.w   sub_FFF57435  ; XREF OUT: 0xFFF57435:sub_FFF57435
  FFF576BF  9081              mov.w   r1, 8+var_4[sp]
  FFF576C1  EF16              mov.l   r1, r6
  FFF576C3  05901500          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF576C7  4716              cmp     r1, r6
  FFF576C9  285F              bge.b   loc_FFF57728  ; XREF OUT: 0xFFF57728:loc_FFF57728
  FFF576CB  B881              movu.w  8+var_4[sp], r1
  FFF576CD  4717              cmp     r1, r7
  FFF576CF  213C              bne.b   loc_FFF5770B  ; XREF OUT: 0xFFF5770B:loc_FFF5770B
  FFF576D1  D70802            mov.w   r8, 8+var_4[sp]
  FFF576D4  D308              mov.w   r8, 8+var_8[sp]
  FFF576D6  EF81              mov.l   r8, r1
  FFF576D8  057B1800          bsr.a   sub_FFF58F53  ; XREF OUT: 0xFFF58F53:sub_FFF58F53
  FFF576DC  EF13              mov.l   r1, r3
  FFF576DE  6040              sub     #4, sp
  FFF576E0  F80400            mov.b   #0, 0Ch+var_C[sp]
  FFF576E3  710204            add     #0Ch+var_8, sp, r2
  FFF576E6  710108            add     #0Ch+var_4, sp, r1
  FFF576E9  6614              mov.l   #1, r4
  FFF576EB  3959FA            bsr.w   sub_FFF57144  ; XREF OUT: 0xFFF57144:sub_FFF57144
  FFF576EE  6240              add     #4, sp
  FFF576F0  6111              cmp     #1, r1
  FFF576F2  18                bne.s   loc_FFF576FA  ; XREF OUT: 0xFFF576FA:loc_FFF576FA
  FFF576F3  B881              movu.w  8+var_4[sp], r1
  FFF576F5  394EFD            bsr.w   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
  FFF576F8  2E0D              bra.b   loc_FFF57705  ; XREF OUT: 0xFFF57705:loc_FFF57705
loc_FFF576FA:
  ; XREF IN: 0xFFF576F2(Code_Near_Jump)
  FFF576FA  390BFD            bsr.w   sub_FFF57405  ; XREF OUT: 0xFFF57405:sub_FFF57405
  FFF576FD  6111              cmp     #1, r1
  FFF576FF  1E                bne.s   loc_FFF57705  ; XREF OUT: 0xFFF57705:loc_FFF57705
  FFF57700  6601              mov.l   #0, r1
  FFF57702  390FFD            bsr.w   sub_FFF57411  ; XREF OUT: 0xFFF57411:sub_FFF57411
loc_FFF57705:
  ; XREF IN: 0xFFF576F8(Code_Near_Jump), 0xFFF576FF(Code_Near_Jump)
  FFF57705  3964FD            bsr.w   sub_FFF57469  ; XREF OUT: 0xFFF57469:sub_FFF57469
  FFF57708  3F6805            rtsd    #14h, r6-r8
loc_FFF5770B:
  ; XREF IN: 0xFFF576CF(Code_Near_Jump)
  FFF5770B  4771              cmp     r7, r1
  FFF5770D  280A              bge.b   loc_FFF57717  ; XREF OUT: 0xFFF57717:loc_FFF57717
  FFF5770F  4718              cmp     r1, r8
  FFF57711  2A06              bgt.b   loc_FFF57717  ; XREF OUT: 0xFFF57717:loc_FFF57717
  FFF57713  6211              add     #1, r1
  FFF57715  2E0C              bra.b   loc_FFF57721  ; XREF OUT: 0xFFF57721:loc_FFF57721
loc_FFF57717:
  ; XREF IN: 0xFFF5770D(Code_Near_Jump), 0xFFF57711(Code_Near_Jump)
  FFF57717  4717              cmp     r1, r7
  FFF57719  280F              bge.b   loc_FFF57728  ; XREF OUT: 0xFFF57728:loc_FFF57728
  FFF5771B  4781              cmp     r8, r1
  FFF5771D  2A0B              bgt.b   loc_FFF57728  ; XREF OUT: 0xFFF57728:loc_FFF57728
  FFF5771F  6011              sub     #1, r1
loc_FFF57721:
  ; XREF IN: 0xFFF57715(Code_Near_Jump)
  FFF57721  9081              mov.w   r1, 8+var_4[sp]
  FFF57723  5F11              movu.w  r1, r1
  FFF57725  391EFD            bsr.w   sub_FFF57443  ; XREF OUT: 0xFFF57443:sub_FFF57443
loc_FFF57728:
  ; XREF IN: 0xFFF576C9(Code_Near_Jump), 0xFFF57719(Code_Near_Jump), 0xFFF5771D(Code_Near_Jump)
  FFF57728  3F6805            rtsd    #14h, r6-r8
