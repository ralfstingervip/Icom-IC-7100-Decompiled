; ============================================================================
; Function: sub_FFF3DE2B
; Address:  0xFFF3DE2B - 0xFFF3DE64 (size=57 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF3DFF7 (sub_FFF3DFF7) [Code_Near_Call]
;   -> 0xFFF40486 (sub_FFF40486) [Code_Near_Call]
;   -> 0xFFF3E140 (sub_FFF3E140) [Code_Near_Call]
; ============================================================================

sub_FFF3DE2B:
  FFF3DE2B  7EA6              push.l  r6
  FFF3DE2D  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DE33  F053              bset    #3, [r5].b
  FFF3DE35  397300            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DE38  39BF01            bsr.w   sub_FFF3DFF7  ; XREF OUT: 0xFFF3DFF7:sub_FFF3DFF7
  FFF3DE3B  FB1A0078          mov.l   #7800h, r1
  FFF3DE3F  05472600          bsr.a   sub_FFF40486  ; XREF OUT: 0xFFF40486:sub_FFF40486
  FFF3DE43  FB4E11C008        mov.l   #byte_8C011, r4  ; XREF OUT: 0x0008C011:byte_8C011
  FFF3DE48  6606              mov.l   #0, r6
loc_FFF3DE4A:
  ; XREF IN: 0xFFF3DE57(Code_Near_Jump)
  FFF3DE4A  F54140            btst    #1, 40h[r4].b
  FFF3DE4D  200E              beq.b   loc_FFF3DE5B  ; XREF OUT: 0xFFF3DE5B:loc_FFF3DE5B
  FFF3DE4F  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF3DE54  F5507A            btst    #0, 7Ah[r5].b
  FFF3DE57  20F3              beq.b   loc_FFF3DE4A  ; XREF OUT: 0xFFF3DE4A:loc_FFF3DE4A
  FFF3DE59  6616              mov.l   #1, r6
loc_FFF3DE5B:
  ; XREF IN: 0xFFF3DE4D(Code_Near_Jump)
  FFF3DE5B  6106              cmp     #0, r6
  FFF3DE5D  1C                bne.s   loc_FFF3DE61  ; XREF OUT: 0xFFF3DE61:loc_FFF3DE61
  FFF3DE5E  39E202            bsr.w   sub_FFF3E140  ; XREF OUT: 0xFFF3E140:sub_FFF3E140
loc_FFF3DE61:
  ; XREF IN: 0xFFF3DE5D(Code_Near_Jump)
  FFF3DE61  3F6601            rtsd    #4, r6-r6
