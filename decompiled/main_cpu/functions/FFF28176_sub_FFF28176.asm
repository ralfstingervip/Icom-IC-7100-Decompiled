; ============================================================================
; Function: sub_FFF28176
; Address:  0xFFF28176 - 0xFFF281D3 (size=93 bytes, chunks=1)
; ============================================================================

sub_FFF28176:
  ; XREF IN: 0xFFF84808(Data_Offset)
  FFF28176  7EA6              push.l  r6
  FFF28178  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2817E  FB627DB10000      mov.l   #byte_B17D, r6  ; XREF OUT: 0x0000B17D:byte_B17D
  FFF28184  FBF27EB10000      mov.l   #byte_B17E, r15  ; XREF OUT: 0x0000B17E:byte_B17E
  FFF2818A  FB1282B10000      mov.l   #byte_B182, r1  ; XREF OUT: 0x0000B182:byte_B182
  FFF28190  FB2286B10000      mov.l   #byte_B186, r2  ; XREF OUT: 0x0000B186:byte_B186
  FFF28196  FB3284B10000      mov.l   #byte_B184, r3  ; XREF OUT: 0x0000B184:byte_B184
  FFF2819C  FB4289B10000      mov.l   #byte_B189, r4  ; XREF OUT: 0x0000B189:byte_B189
  FFF281A2  C465B2            mov.b   [r6], 0B2h[r5]
  FFF281A5  C4F5B3            mov.b   [r15], 0B3h[r5]
  FFF281A8  C415B5            mov.b   [r1], 0B5h[r5]
  FFF281AB  C425B7            mov.b   [r2], 0B7h[r5]
  FFF281AE  C435B9            mov.b   [r3], 0B9h[r5]
  FFF281B1  C445BB            mov.b   [r4], 0BBh[r5]
  FFF281B4  C5650BBD          mov.b   0Bh[r6], 0BDh[r5]
  FFF281B8  C5650EBE          mov.b   0Eh[r6], 0BEh[r5]
  FFF281BC  C5F501B4          mov.b   1[r15], 0B4h[r5]
  FFF281C0  C51501B6          mov.b   1[r1], 0B6h[r5]
  FFF281C4  C52501B8          mov.b   1[r2], 0B8h[r5]
  FFF281C8  C53501BA          mov.b   1[r3], 0BAh[r5]
  FFF281CC  C54501BC          mov.b   1[r4], 0BCh[r5]
  FFF281D0  3F6601            rtsd    #4, r6-r6
