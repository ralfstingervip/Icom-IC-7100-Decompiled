; ============================================================================
; Function: sub_FFF11348
; Address:  0xFFF11348 - 0xFFF113BD (size=117 bytes, chunks=1)
; ============================================================================

sub_FFF11348:
  ; XREF IN: 0xFFF7E454(Data_Offset)
  FFF11348  FB42C08A0000      mov.l   #byte_8AC0, r4  ; XREF OUT: 0x00008AC0:byte_8AC0
  FFF1134E  5845              movu.b  [r4], r5
  FFF11350  6601              mov.l   #0, r1
  FFF11352  6125              cmp     #2, r5
  FFF11354  2137              bne.b   loc_FFF1138B  ; XREF OUT: 0xFFF1138B:loc_FFF1138B
  FFF11356  6605              mov.l   #0, r5
  FFF11358  7354C78701        add     #187C7h, r5, r4
  FFF1135D  7355CBB600        add     #0B6CBh, r5, r5
  FFF11362  4314              sub     r1, r4
  FFF11364  4315              sub     r1, r5
  FFF11366  4354              sub     r5, r4
  FFF11368  71421F            add     #1Fh, r4, r2
  FFF1136B  6604              mov.l   #0, r4
  FFF1136D  7345EDD901        add     #1D9EDh, r4, r5
  FFF11372  734442D201        add     #1D242h, r4, r4
  FFF11377  4315              sub     r1, r5
  FFF11379  4314              sub     r1, r4
  FFF1137B  4345              sub     r4, r5
  FFF1137D  71551F            add     #1Fh, r5, r5
  FFF11380  6852              shlr    #5, r2
  FFF11382  6855              shlr    #5, r5
  FFF11384  FF2425            add     r2, r5, r4
  FFF11387  6014              sub     #1, r4
  FFF11389  2E18              bra.b   loc_FFF113A1  ; XREF OUT: 0xFFF113A1:loc_FFF113A1
loc_FFF1138B:
  ; XREF IN: 0xFFF11354(Code_Near_Jump)
  FFF1138B  6604              mov.l   #0, r4
  FFF1138D  734520DF01        add     #1DF20h, r4, r5
  FFF11392  4315              sub     r1, r5
  FFF11394  FF0411            sub     r1, r1, r4
  FFF11397  4345              sub     r4, r5
  FFF11399  71553F            add     #3Fh, r5, r5 ; '?'
  FFF1139C  FD8554            shlr    #5, r5, r4
  FFF1139F  6014              sub     #1, r4
loc_FFF113A1:
  ; XREF IN: 0xFFF11389(Code_Near_Jump)
  FFF113A1  FB52302C0000      mov.l   #byte_2C30, r5  ; XREF OUT: 0x00002C30:byte_2C30
  FFF113A7  5C55              movu.w  [r5], r5
  FFF113A9  5F44              movu.w  r4, r4
  FFF113AB  76159600          mul     #96h, r5
  FFF113AF  FC2345            div     r4, r5
  FFF113B2  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF113B8  CB451F03          mov.b   r5, 31Fh[r4]
  FFF113BC  02                rts
