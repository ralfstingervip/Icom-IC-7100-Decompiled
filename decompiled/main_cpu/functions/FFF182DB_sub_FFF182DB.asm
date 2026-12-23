; ============================================================================
; Function: sub_FFF182DB
; Address:  0xFFF182DB - 0xFFF1830A (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF17632 (sub_FFF17632) [Code_Near_Call]
; ============================================================================

sub_FFF182DB:
  ; XREF IN: 0xFFF17632(Code_Near_Call)
  FFF182DB  FB22BED30000      mov.l   #byte_D3BE, r2  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF182E1  FB1200A90000      mov.l   #byte_A900, r1  ; XREF OUT: 0x0000A900:byte_A900
  FFF182E7  754397            mov.l   #-69h, r3
  FFF182EA  7F8F              smovf
  FFF182EC  FB2200A90000      mov.l   #byte_A900, r2  ; XREF OUT: 0x0000A900:byte_A900
  FFF182F2  FB1299A90000      mov.l   #byte_A999, r1  ; XREF OUT: 0x0000A999:byte_A999
  FFF182F8  754399            mov.l   #-67h, r3
  FFF182FB  7F8F              smovf
  FFF182FD  6605              mov.l   #0, r5
  FFF182FF  FB42D82C0000      mov.l   #byte_2CD8, r4  ; XREF OUT: 0x00002CD8:byte_2CD8
  FFF18305  D345              mov.w   r5, [r4]
  FFF18307  80C5              mov.b   r5, 2[r4]
  FFF18309  02                rts
