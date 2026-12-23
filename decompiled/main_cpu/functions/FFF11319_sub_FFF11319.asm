; ============================================================================
; Function: sub_FFF11319
; Address:  0xFFF11319 - 0xFFF11348 (size=47 bytes, chunks=1)
; ============================================================================

sub_FFF11319:
  ; XREF IN: 0xFFF7E464(Data_Offset), 0xFFF7E474(Data_Offset)
  FFF11319  6602              mov.l   #0, r2
  FFF1131B  FB42302C0000      mov.l   #byte_2C30, r4  ; XREF OUT: 0x00002C30:byte_2C30
  FFF11321  732520DF01        add     #1DF20h, r2, r5
  FFF11326  5C43              movu.w  [r4], r3
  FFF11328  4325              sub     r2, r5
  FFF1132A  FF0422            sub     r2, r2, r4
  FFF1132D  4345              sub     r4, r5
  FFF1132F  71553F            add     #3Fh, r5, r5 ; '?'
  FFF11332  6855              shlr    #5, r5
  FFF11334  76139600          mul     #96h, r3
  FFF11338  6015              sub     #1, r5
  FFF1133A  FC2753            divu    r5, r3
  FFF1133D  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF11343  CB531F03          mov.b   r3, 31Fh[r5]
  FFF11347  02                rts
