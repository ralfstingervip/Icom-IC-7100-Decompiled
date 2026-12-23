; ============================================================================
; Function: sub_FFF6D91D
; Address:  0xFFF6D91D - 0xFFF6D976 (size=89 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64DC5 (sub_FFF64D38) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6DA05 (sub_FFF6DA05) [Code_Near_Call]
; ============================================================================

sub_FFF6D91D:
  ; XREF IN: 0xFFF64DC5(Code_Near_Call)
  FFF6D91D  FB4243210100      mov.l   #byte_12143, r4  ; XREF OUT: 0x00012143:byte_12143
  FFF6D923  F84402            mov.b   #2, [r4]
  FFF6D926  6605              mov.l   #0, r5
  FFF6D928  FB427C260100      mov.l   #byte_1267C, r4  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6D92E  C345              mov.b   r5, [r4]
  FFF6D930  FB427D260100      mov.l   #byte_1267D, r4  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6D936  C345              mov.b   r5, [r4]
  FFF6D938  39CD00            bsr.w   sub_FFF6DA05  ; XREF OUT: 0xFFF6DA05:sub_FFF6DA05
  FFF6D93B  6605              mov.l   #0, r5
  FFF6D93D  FB4245210100      mov.l   #byte_12145, r4  ; XREF OUT: 0x00012145:byte_12145
  FFF6D943  C345              mov.b   r5, [r4]
  FFF6D945  FB4246210100      mov.l   #byte_12146, r4  ; XREF OUT: 0x00012146:byte_12146
  FFF6D94B  C345              mov.b   r5, [r4]
  FFF6D94D  FB4247210100      mov.l   #byte_12147, r4  ; XREF OUT: 0x00012147:byte_12147
  FFF6D953  C345              mov.b   r5, [r4]
  FFF6D955  FB4248210100      mov.l   #byte_12148, r4  ; XREF OUT: 0x00012148:byte_12148
  FFF6D95B  C345              mov.b   r5, [r4]
  FFF6D95D  FB4249210100      mov.l   #byte_12149, r4  ; XREF OUT: 0x00012149:byte_12149
  FFF6D963  C345              mov.b   r5, [r4]
  FFF6D965  FB42BD200100      mov.l   #byte_120BD, r4  ; XREF OUT: 0x000120BD:byte_120BD
  FFF6D96B  C345              mov.b   r5, [r4]
  FFF6D96D  FB4244210100      mov.l   #byte_12144, r4  ; XREF OUT: 0x00012144:byte_12144
  FFF6D973  C345              mov.b   r5, [r4]
  FFF6D975  02                rts
