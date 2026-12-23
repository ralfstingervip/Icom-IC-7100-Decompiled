; ============================================================================
; Function: sub_FFF14278
; Address:  0xFFF14278 - 0xFFF142FD (size=138 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF14213 (sub_FFF14213) [Code_Near_Call]
;   -> 0xFFF142FD (sub_FFF37D61) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF14278..0xFFF142FD ---
sub_FFF14278:
  FFF14278  FB1237BF0000      mov.l   #byte_BF37, r1  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF1427E  2E77              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF14280  FB124FBF0000      mov.l   #byte_BF4F, r1  ; XREF OUT: 0x0000BF4F:byte_BF4F
  FFF14286  2E6F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF14288  FB1267BF0000      mov.l   #byte_BF67, r1  ; XREF OUT: 0x0000BF67:byte_BF67
  FFF1428E  2E67              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF14290  FB127FBF0000      mov.l   #byte_BF7F, r1  ; XREF OUT: 0x0000BF7F:byte_BF7F
  FFF14296  2E5F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF14298  FB1297BF0000      mov.l   #byte_BF97, r1  ; XREF OUT: 0x0000BF97:byte_BF97
  FFF1429E  2E57              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142A0  FB12AFBF0000      mov.l   #byte_BFAF, r1  ; XREF OUT: 0x0000BFAF:byte_BFAF
  FFF142A6  2E4F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142A8  FB12C7BF0000      mov.l   #byte_BFC7, r1  ; XREF OUT: 0x0000BFC7:byte_BFC7
  FFF142AE  2E47              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142B0  FB12DFBF0000      mov.l   #byte_BFDF, r1  ; XREF OUT: 0x0000BFDF:byte_BFDF
  FFF142B6  2E3F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142B8  FB12F7BF0000      mov.l   #byte_BFF7, r1  ; XREF OUT: 0x0000BFF7:byte_BFF7
  FFF142BE  2E37              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142C0  FB120FC00000      mov.l   #byte_C00F, r1  ; XREF OUT: 0x0000C00F:byte_C00F
  FFF142C6  2E2F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142C8  FB1227C00000      mov.l   #byte_C027, r1  ; XREF OUT: 0x0000C027:byte_C027
  FFF142CE  2E27              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142D0  FB123FC00000      mov.l   #byte_C03F, r1  ; XREF OUT: 0x0000C03F:byte_C03F
  FFF142D6  2E1F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142D8  FB1257C00000      mov.l   #byte_C057, r1  ; XREF OUT: 0x0000C057:byte_C057
  FFF142DE  2E17              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142E0  FB126FC00000      mov.l   #byte_C06F, r1  ; XREF OUT: 0x0000C06F:byte_C06F
  FFF142E6  2E0F              bra.b   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142E8  FB1287C00000      mov.l   #byte_C087, r1  ; XREF OUT: 0x0000C087:byte_C087
  FFF142EE  0F                bra.s   loc_FFF142F5  ; XREF OUT: 0xFFF142F5:loc_FFF142F5
  FFF142EF  FB129FC00000      mov.l   #byte_C09F, r1  ; XREF OUT: 0x0000C09F:byte_C09F
loc_FFF142F5:
  ; XREF IN: 0xFFF1427E(Code_Near_Jump), 0xFFF14286(Code_Near_Jump), 0xFFF1428E(Code_Near_Jump), 0xFFF14296(Code_Near_Jump), 0xFFF1429E(Code_Near_Jump), 0xFFF142A6(Code_Near_Jump), 0xFFF142AE(Code_Near_Jump), 0xFFF142B6(Code_Near_Jump), ... (+7)
  FFF142F5  391EFF            bsr.w   sub_FFF14213  ; XREF OUT: 0xFFF14213:sub_FFF14213
  FFF142F8  6101              cmp     #0, r1
  FFF142FA  1B                bne.s   loc_FFF142FD  ; XREF OUT: 0xFFF142FD:loc_FFF142FD
  FFF142FB  6606              mov.l   #0, r6
; --- Chunk 0xFFF142FD..0xFFF14302 ---
loc_FFF142FD:
  ; XREF IN: 0xFFF1426A(Code_Near_Jump), 0xFFF142FA(Code_Near_Jump)
  FFF142FD  EF61              mov.l   r6, r1
  FFF142FF  3F6601            rtsd    #4, r6-r6
