; ============================================================================
; Function: sub_FFF51ABD
; Address:  0xFFF51ABD - 0xFFF51B28 (size=107 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51D4B (sub_FFF51D49) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF58E4E (sub_FFF58E4E) [Code_Near_Call]
;   -> 0xFFF58EA6 (sub_FFF58EA6) [Code_Near_Call]
;   -> 0xFFF58E7A (sub_FFF58E7A) [Code_Near_Call]
;   -> 0xFFF58DD4 (sub_FFF58DD4) [Code_Near_Call]
;   -> 0xFFF58C82 (sub_FFF58C82) [Code_Near_Call]
; ============================================================================

sub_FFF51ABD:
  ; XREF IN: 0xFFF51D4B(Code_Near_Call)
  FFF51ABD  6E6C              pushm   r6-r12
  FFF51ABF  664C              mov.l   #4, r12
  FFF51AC1  FB92440D0000      mov.l   #byte_D44, r9  ; XREF OUT: 0x00000D44:byte_D44
  FFF51AC7  FB72680D0000      mov.l   #byte_D68, r7  ; XREF OUT: 0x00000D68:byte_D68
  FFF51ACD  FB62340D0000      mov.l   #byte_D34, r6  ; XREF OUT: 0x00000D34:byte_D34
  FFF51AD3  FB82480D0000      mov.l   #byte_D48, r8  ; XREF OUT: 0x00000D48:byte_D48
  FFF51AD9  FBA2140D0000      mov.l   #byte_D14, r10  ; XREF OUT: 0x00000D14:byte_D14
  FFF51ADF  FBB2D40C0000      mov.l   #byte_CD4, r11  ; XREF OUT: 0x00000CD4:byte_CD4
loc_FFF51AE5:
  ; XREF IN: 0xFFF51B23(Code_Near_Jump)
  FFF51AE5  5C72              movu.w  [r7], r2
  FFF51AE7  7702FFFF00        cmp     #0FFFFh, r2
  FFF51AEC  2028              beq.b   loc_FFF51B14  ; XREF OUT: 0xFFF51B14:loc_FFF51B14
  FFF51AEE  EFB1              mov.l   r11, r1
  FFF51AF0  055E7300          bsr.a   sub_FFF58E4E  ; XREF OUT: 0xFFF58E4E:sub_FFF58E4E
  FFF51AF4  5C72              movu.w  [r7], r2
  FFF51AF6  EFA1              mov.l   r10, r1
  FFF51AF8  05AE7300          bsr.a   sub_FFF58EA6  ; XREF OUT: 0xFFF58EA6:sub_FFF58EA6
  FFF51AFC  5C72              movu.w  [r7], r2
  FFF51AFE  EF81              mov.l   r8, r1
  FFF51B00  057A7300          bsr.a   sub_FFF58E7A  ; XREF OUT: 0xFFF58E7A:sub_FFF58E7A
  FFF51B04  5C71              movu.w  [r7], r1
  FFF51B06  05CE7200          bsr.a   sub_FFF58DD4  ; XREF OUT: 0xFFF58DD4:sub_FFF58DD4
  FFF51B0A  E361              mov.l   r1, [r6]
  FFF51B0C  5C71              movu.w  [r7], r1
  FFF51B0E  05747100          bsr.a   sub_FFF58C82  ; XREF OUT: 0xFFF58C82:sub_FFF58C82
  FFF51B12  C391              mov.b   r1, [r9]
loc_FFF51B14:
  ; XREF IN: 0xFFF51AEC(Code_Near_Jump)
  FFF51B14  71BB10            add     #10h, r11, r11
  FFF51B17  628A              add     #8, r10
  FFF51B19  6288              add     #8, r8
  FFF51B1B  6246              add     #4, r6
  FFF51B1D  6227              add     #2, r7
  FFF51B1F  6219              add     #1, r9
  FFF51B21  601C              sub     #1, r12
  FFF51B23  21C2              bne.b   loc_FFF51AE5  ; XREF OUT: 0xFFF51AE5:loc_FFF51AE5
  FFF51B25  3F6C07            rtsd    #1Ch, r6-r12
