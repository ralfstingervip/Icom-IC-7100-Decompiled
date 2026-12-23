; ============================================================================
; Function: sub_FFF0C3B9
; Address:  0xFFF0C3B9 - 0xFFF0C488 (size=207 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0C846 (sub_FFF0C816) [Code_Near_Jump]
;   <- 0xFFF0D7B9 (sub_FFF0D799) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF66283 (sub_FFF66283) [Code_Near_Call]
;   -> 0xFFF6F249 (sub_FFF6F249) [Code_Near_Call]
;   -> 0xFFF6F253 (sub_FFF6F253) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF0C186 (sub_FFF0C186) [Code_Near_Call]
;   -> 0xFFF1D4EB (sub_FFF1D4EB) [Code_Near_Call]
;   -> 0xFFF1D52B (sub_FFF1D52B) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF0C3B9:
  ; XREF IN: 0xFFF0C846(Code_Near_Jump), 0xFFF0D7B9(Code_Near_Call)
  FFF0C3B9  7EA6              push.l  r6
  FFF0C3BB  FB322EC40000      mov.l   #byte_C42E, r3  ; XREF OUT: 0x0000C42E:byte_C42E
  FFF0C3C1  FB42C98A0000      mov.l   #byte_8AC9, r4  ; XREF OUT: 0x00008AC9:byte_8AC9
  FFF0C3C7  C034              mov.b   [r3], [r4]
  FFF0C3C9  FB42CA8A0000      mov.l   #byte_8ACA, r4  ; XREF OUT: 0x00008ACA:byte_8ACA
  FFF0C3CF  C13401            mov.b   1[r3], [r4]
  FFF0C3D2  FB42CB8A0000      mov.l   #byte_8ACB, r4  ; XREF OUT: 0x00008ACB:byte_8ACB
  FFF0C3D8  6612              mov.l   #1, r2
  FFF0C3DA  EF16              mov.l   r1, r6
  FFF0C3DC  F844FF            mov.b   #-1, [r4]
  FFF0C3DF  EF21              mov.l   r2, r1
  FFF0C3E1  05A29E05          bsr.a   sub_FFF66283  ; XREF OUT: 0xFFF66283:sub_FFF66283
  FFF0C3E5  05642E06          bsr.a   sub_FFF6F249  ; XREF OUT: 0xFFF6F249:sub_FFF6F249
  FFF0C3E9  6601              mov.l   #0, r1
  FFF0C3EB  05682E06          bsr.a   sub_FFF6F253  ; XREF OUT: 0xFFF6F253:sub_FFF6F253
  FFF0C3EF  6601              mov.l   #0, r1
  FFF0C3F1  05CF1506          bsr.a   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF0C3F5  FB2274030000      mov.l   #byte_374, r2  ; XREF OUT: 0x00000374:byte_374
  FFF0C3FB  5825              movu.b  [r2], r5
  FFF0C3FD  5B66              movu.b  r6, r6
  FFF0C3FF  6105              cmp     #0, r5
  FFF0C401  210E              bne.b   loc_FFF0C40F  ; XREF OUT: 0xFFF0C40F:loc_FFF0C40F
  FFF0C403  FB5274030000      mov.l   #byte_374, r5  ; XREF OUT: 0x00000374:byte_374
  FFF0C409  F15811            bclr    #0, 11h[r5].b
  FFF0C40C  F15F12            bclr    #7, 12h[r5].b
loc_FFF0C40F:
  ; XREF IN: 0xFFF0C401(Code_Near_Jump)
  FFF0C40F  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C415  F13F11            bclr    #7, 11h[r3].b
  FFF0C418  FB42CC8A0000      mov.l   #byte_8ACC, r4  ; XREF OUT: 0x00008ACC:byte_8ACC
  FFF0C41E  B245              movu.b  8[r4], r5
  FFF0C420  F13D11            bclr    #5, 11h[r3].b
  FFF0C423  6115              cmp     #1, r5
  FFF0C425  2030              beq.b   loc_FFF0C455  ; XREF OUT: 0xFFF0C455:loc_FFF0C455
  FFF0C427  F13D12            bclr    #5, 12h[r3].b
  FFF0C42A  6106              cmp     #0, r6
  FFF0C42C  2120              bne.b   loc_FFF0C44C  ; XREF OUT: 0xFFF0C44C:loc_FFF0C44C
  FFF0C42E  F13311            bset    #3, 11h[r3].b
  FFF0C431  6605              mov.l   #0, r5
  FFF0C433  A02D              mov.l   r5, 4[r2]
  FFF0C435  A0A5              mov.l   r5, 8[r2]
  FFF0C437  8325              mov.b   r5, 0Ch[r2]
  FFF0C439  6621              mov.l   #2, r1
  FFF0C43B  F13A11            bclr    #2, 11h[r3].b
  FFF0C43E  3948FD            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0C441  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0C447  F054              bset    #4, [r5].b
  FFF0C449  3F6601            rtsd    #4, r6-r6
loc_FFF0C44C:
  ; XREF IN: 0xFFF0C42C(Code_Near_Jump)
  FFF0C44C  059F1001          bsr.a   sub_FFF1D4EB  ; XREF OUT: 0xFFF1D4EB:sub_FFF1D4EB
  FFF0C450  05DB1001          bsr.a   sub_FFF1D52B  ; XREF OUT: 0xFFF1D52B:sub_FFF1D52B
  FFF0C454  0F                bra.s   loc_FFF0C45B  ; XREF OUT: 0xFFF0C45B:loc_FFF0C45B
loc_FFF0C455:
  ; XREF IN: 0xFFF0C425(Code_Near_Jump)
  FFF0C455  F13512            bset    #5, 12h[r3].b
  FFF0C458  F13C12            bclr    #4, 12h[r3].b
loc_FFF0C45B:
  ; XREF IN: 0xFFF0C454(Code_Near_Jump)
  FFF0C45B  FB3274030000      mov.l   #byte_374, r3  ; XREF OUT: 0x00000374:byte_374
  FFF0C461  F13311            bset    #3, 11h[r3].b
  FFF0C464  6605              mov.l   #0, r5
  FFF0C466  A03D              mov.l   r5, 4[r3]
  FFF0C468  A0B5              mov.l   r5, 8[r3]
  FFF0C46A  8335              mov.b   r5, 0Ch[r3]
  FFF0C46C  6621              mov.l   #2, r1
  FFF0C46E  F13A11            bclr    #2, 11h[r3].b
  FFF0C471  3915FD            bsr.w   sub_FFF0C186  ; XREF OUT: 0xFFF0C186:sub_FFF0C186
  FFF0C474  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF0C47A  F054              bset    #4, [r5].b
  FFF0C47C  6116              cmp     #1, r6
  FFF0C47E  1F                bne.s   loc_FFF0C485  ; XREF OUT: 0xFFF0C485:loc_FFF0C485
  FFF0C47F  66F1              mov.l   #0Fh, r1
  FFF0C481  054F97FF          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
loc_FFF0C485:
  ; XREF IN: 0xFFF0C47E(Code_Near_Jump)
  FFF0C485  3F6601            rtsd    #4, r6-r6
