; ============================================================================
; Function: sub_FFF36E9C
; Address:  0xFFF36E9C - 0xFFF36ECD (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C018 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF36E9C:
  ; XREF IN: 0xFFF1C018(Code_Near_Call)
  FFF36E9C  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36EA2  F14F8C            bclr    #7, 8Ch[r4].b
  FFF36EA5  F84600            mov.l   #0, [r4]
  FFF36EA8  FB1239080000      mov.l   #byte_839, r1  ; XREF OUT: 0x00000839:byte_839
  FFF36EAE  6623              mov.l   #2, r3
  FFF36EB0  6602              mov.l   #0, r2
  FFF36EB2  7F88              sstr.b
  FFF36EB4  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF36EBA  F9462400          mov.l   #0, 90h[r4]
  FFF36EBE  F9494BFFFF        mov.w   #-1, 96h[r4]
  FFF36EC3  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF36EC9  F84400            mov.b   #0, [r4]
  FFF36ECC  02                rts
