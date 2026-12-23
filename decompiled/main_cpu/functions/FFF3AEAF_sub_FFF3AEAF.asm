; ============================================================================
; Function: sub_FFF3AEAF
; Address:  0xFFF3AEAF - 0xFFF3AEC4 (size=21 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3AE09 (sub_FFF3ADF7) [Code_Near_Call]
; ============================================================================

sub_FFF3AEAF:
  ; XREF IN: 0xFFF3AE09(Code_Near_Call)
  FFF3AEAF  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3AEB5  FB16FF            mov.l   #-1, r1
  FFF3AEB8  F457              btst    #7, [r5].b
  FFF3AEBA  19                bne.s   loc_FFF3AEC3  ; XREF OUT: 0xFFF3AEC3:loc_FFF3AEC3
  FFF3AEBB  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF3AEC1  EC41              mov.l   [r4], r1
loc_FFF3AEC3:
  ; XREF IN: 0xFFF3AEBA(Code_Near_Jump)
  FFF3AEC3  02                rts
