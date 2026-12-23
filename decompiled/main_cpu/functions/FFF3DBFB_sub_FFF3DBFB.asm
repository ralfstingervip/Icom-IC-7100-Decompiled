; ============================================================================
; Function: sub_FFF3DBFB
; Address:  0xFFF3DBFB - 0xFFF3DC6A (size=111 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF06074 (sub_FFF05F65) [Code_Near_Call]
;   <- 0xFFF1B7A8 (sub_FFF1B771) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9EDE4: '000000'
; ============================================================================

sub_FFF3DBFB:
  ; XREF IN: 0xFFF06074(Code_Near_Call), 0xFFF1B7A8(Code_Near_Call)
  FFF3DBFB  FB1262D90000      mov.l   #byte_D962, r1  ; XREF OUT: 0x0000D962:byte_D962
  FFF3DC01  754310            mov.l   #10h, r3
  FFF3DC04  6602              mov.l   #0, r2
  FFF3DC06  7F88              sstr.b
  FFF3DC08  FB1272D90000      mov.l   #byte_D972, r1  ; XREF OUT: 0x0000D972:byte_D972
  FFF3DC0E  754310            mov.l   #10h, r3
  FFF3DC11  6602              mov.l   #0, r2
  FFF3DC13  7F88              sstr.b
  FFF3DC15  FB1240D90000      mov.l   #byte_D940, r1  ; XREF OUT: 0x0000D940:byte_D940
  FFF3DC1B  754322            mov.l   #22h, r3 ; '"'
  FFF3DC1E  6602              mov.l   #0, r2
  FFF3DC20  7F88              sstr.b
  FFF3DC22  FB1284D90000      mov.l   #byte_D984, r1  ; XREF OUT: 0x0000D984:byte_D984
  FFF3DC28  75433F            mov.l   #3Fh, r3 ; '?'
  FFF3DC2B  6602              mov.l   #0, r2
  FFF3DC2D  7F88              sstr.b
  FFF3DC2F  FB1245D90000      mov.l   #byte_D945, r1  ; XREF OUT: 0x0000D945:byte_D945
  FFF3DC35  FB22E4EDF9FF      mov.l   #a000000, r2; "000000"  ; XREF OUT: 0xFFF9EDE4:a000000
  FFF3DC3B  6663              mov.l   #6, r3
  FFF3DC3D  7F8F              smovf
  FFF3DC3F  FB124BD90000      mov.l   #byte_D94B, r1  ; XREF OUT: 0x0000D94B:byte_D94B
  FFF3DC45  FB22E4EDF9FF      mov.l   #a000000, r2; "000000"  ; XREF OUT: 0xFFF9EDE4:a000000
  FFF3DC4B  6663              mov.l   #6, r3
  FFF3DC4D  7F8F              smovf
  FFF3DC4F  6605              mov.l   #0, r5
  FFF3DC51  FB42C3D90000      mov.l   #byte_D9C3, r4  ; XREF OUT: 0x0000D9C3:byte_D9C3
  FFF3DC57  C345              mov.b   r5, [r4]
  FFF3DC59  FB4283D90000      mov.l   #byte_D983, r4  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DC5F  C345              mov.b   r5, [r4]
  FFF3DC61  FB4282D90000      mov.l   #byte_D982, r4  ; XREF OUT: 0x0000D982:byte_D982
  FFF3DC67  C345              mov.b   r5, [r4]
  FFF3DC69  02                rts
