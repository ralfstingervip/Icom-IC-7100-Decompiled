; ============================================================================
; Function: sub_FFF4DE55
; Address:  0xFFF4DE55 - 0xFFF4DE82 (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF43BEF (sub_FFF43BC7) [Code_Near_Call]
;   <- 0xFFF43C56 (sub_FFF43BC1) [Code_Near_Call]
; ============================================================================

sub_FFF4DE55:
  ; XREF IN: 0xFFF43BEF(Code_Near_Call), 0xFFF43C56(Code_Near_Call)
  FFF4DE55  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF4DE5B  6601              mov.l   #0, r1
  FFF4DE5D  F456              btst    #6, [r5].b
  FFF4DE5F  2122              bne.b   loc_FFF4DE81  ; XREF OUT: 0xFFF4DE81:loc_FFF4DE81
  FFF4DE61  FB42ADD50000      mov.l   #byte_D5AD, r4  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF4DE67  5844              movu.b  [r4], r4
  FFF4DE69  FB52BFD30000      mov.l   #byte_D3BF, r5  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF4DE6F  751424            mul     #24h, r4 ; '$'
  FFF4DE72  4B45              add     r4, r5
  FFF4DE74  B15C              movu.b  5[r5], r4
  FFF4DE76  6DD4              shll    #1Dh, r4
  FFF4DE78  69E4              shlr    #1Eh, r4
  FFF4DE7A  5B45              movu.b  r4, r5
  FFF4DE7C  6105              cmp     #0, r5
  FFF4DE7E  13                beq.s   loc_FFF4DE81  ; XREF OUT: 0xFFF4DE81:loc_FFF4DE81
  FFF4DE7F  6611              mov.l   #1, r1
loc_FFF4DE81:
  ; XREF IN: 0xFFF4DE5F(Code_Near_Jump), 0xFFF4DE7E(Code_Near_Jump)
  FFF4DE81  02                rts
