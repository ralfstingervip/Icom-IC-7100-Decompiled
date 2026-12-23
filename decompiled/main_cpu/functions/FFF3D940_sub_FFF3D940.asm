; ============================================================================
; Function: sub_FFF3D940
; Address:  0xFFF3D940 - 0xFFF3D96E (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D7DE (sub_FFF3D6F5) [Code_Near_Call]
; ============================================================================

sub_FFF3D940:
  ; XREF IN: 0xFFF3D7DE(Code_Near_Call)
  FFF3D940  FB52B2360000      mov.l   #byte_36B2, r5  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3D946  6614              mov.l   #1, r4
  FFF3D948  FB22B3C20000      mov.l   #byte_C2B3, r2  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF3D94E  C75434            mov.b   r4, 34h[r5]
  FFF3D951  C625380130        mov.b   138h[r2], 30h[r5]
  FFF3D956  C75436            mov.b   r4, 36h[r5]
  FFF3D959  C7542C            mov.b   r4, 2Ch[r5]
  FFF3D95C  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF3D962  3C5D00            mov.b   #0, 0Dh[r5]
  FFF3D965  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3D96B  F056              bset    #6, [r5].b
  FFF3D96D  02                rts
