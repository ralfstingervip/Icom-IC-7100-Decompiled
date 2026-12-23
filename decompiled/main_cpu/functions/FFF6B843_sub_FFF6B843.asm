; ============================================================================
; Function: sub_FFF6B843
; Address:  0xFFF6B843 - 0xFFF6B8AC (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6B833 (sub_FFF6B7D4) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF6B630 (sub_FFF6B630) [Code_Near_Call]
;   -> 0xFFF6B750 (sub_FFF6B750) [Code_Near_Call]
;   -> 0xFFF4F790 (sub_FFF4F790) [Code_Near_Call]
; ============================================================================

sub_FFF6B843:
  ; XREF IN: 0xFFF6B833(Code_Near_Call)
  FFF6B843  6040              sub     #4, sp
  FFF6B845  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF6B84B  B94D              movu.w  0Ah[r4], r5
  FFF6B84D  755536            cmp     #36h, r5 ; '6'
  FFF6B850  2115              bne.b   loc_FFF6B865  ; XREF OUT: 0xFFF6B865:loc_FFF6B865
  FFF6B852  FB220C1B0000      mov.l   #byte_1B0C, r2  ; XREF OUT: 0x00001B0C:byte_1B0C
  FFF6B858  FB12A8210000      mov.l   #byte_21A8, r1  ; XREF OUT: 0x000021A8:byte_21A8
  FFF6B85E  754387            mov.l   #-79h, r3
  FFF6B861  7F8F              smovf
  FFF6B863  2E26              bra.b   loc_FFF6B889  ; XREF OUT: 0xFFF6B889:loc_FFF6B889
loc_FFF6B865:
  ; XREF IN: 0xFFF6B850(Code_Near_Jump)
  FFF6B865  39CBFD            bsr.w   sub_FFF6B630  ; XREF OUT: 0xFFF6B630:sub_FFF6B630
  FFF6B868  EF15              mov.l   r1, r5
  FFF6B86A  FD748504          div     #4, r5
  FFF6B86E  6345              mul     #4, r5
  FFF6B870  FF0251            sub     r5, r1, r2
  FFF6B873  EF01              mov.l   sp, r1
  FFF6B875  5B22              movu.b  r2, r2
  FFF6B877  39D9FE            bsr.w   sub_FFF6B750  ; XREF OUT: 0xFFF6B750:sub_FFF6B750
  FFF6B87A  EC02              mov.l   4+var_4[sp], r2
  FFF6B87C  FB12A8210000      mov.l   #byte_21A8, r1  ; XREF OUT: 0x000021A8:byte_21A8
  FFF6B882  6222              add     #2, r2
  FFF6B884  754387            mov.l   #-79h, r3
  FFF6B887  7F8F              smovf
loc_FFF6B889:
  ; XREF IN: 0xFFF6B863(Code_Near_Jump)
  FFF6B889  6623              mov.l   #2, r3
  FFF6B88B  FB4280220000      mov.l   #byte_2280, r4  ; XREF OUT: 0x00002280:byte_2280
  FFF6B891  FB5260220000      mov.l   #byte_2260, r5  ; XREF OUT: 0x00002260:byte_2260
  FFF6B897  6612              mov.l   #1, r2
loc_FFF6B899:
  ; XREF IN: 0xFFF6B8A4(Code_Near_Jump)
  FFF6B899  F854FF            mov.b   #-1, [r5]
  FFF6B89C  FD2042            mov.b   r2, [r4+]
  FFF6B89F  715510            add     #10h, r5, r5
  FFF6B8A2  6013              sub     #1, r3
  FFF6B8A4  21F5              bne.b   loc_FFF6B899  ; XREF OUT: 0xFFF6B899:loc_FFF6B899
  FFF6B8A6  05EA3EFE          bsr.a   sub_FFF4F790  ; XREF OUT: 0xFFF4F790:sub_FFF4F790
  FFF6B8AA  6701              rtsd    #1
