; ============================================================================
; Function: sub_FFF51CB3
; Address:  0xFFF51CB3 - 0xFFF51D49 (size=150 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF509C8 (sub_FFF509BE) [Code_Near_Jump]
;   <- 0xFFF50D44 (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50E44 (sub_FFF50E1C) [Code_Near_Call]
;   <- 0xFFF50F03 (sub_FFF50ED5) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF58F84 (sub_FFF58F84) [Code_Near_Call]
;   -> 0xFFF58F90 (sub_FFF58F90) [Code_Near_Call]
;   -> 0xFFF51B28 (sub_FFF51B28) [Code_Near_Call]
;   -> 0xFFF4D11F (sub_FFF4D11F) [Code_Near_Call]
;   -> 0xFFF4D283 (sub_FFF4D283) [Code_Near_Call]
;   -> 0xFFF51BA8 (sub_FFF51BA8) [Code_Near_Call]
; ============================================================================

sub_FFF51CB3:
  ; XREF IN: 0xFFF509C8(Code_Near_Jump), 0xFFF50D44(Code_Near_Call), 0xFFF50E44(Code_Near_Call), 0xFFF50F03(Code_Near_Call)
  FFF51CB3  6E67              pushm   r6-r7
  FFF51CB5  FB72C40C0000      mov.l   #byte_CC4, r7  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51CBB  EF16              mov.l   r1, r6
  FFF51CBD  5871              movu.b  [r7], r1
  FFF51CBF  5B66              movu.b  r6, r6
  FFF51CC1  05C37200          bsr.a   sub_FFF58F84  ; XREF OUT: 0xFFF58F84:sub_FFF58F84
  FFF51CC5  90F1              mov.w   r1, 4[r7]
  FFF51CC7  5871              movu.b  [r7], r1
  FFF51CC9  05C77200          bsr.a   sub_FFF58F90  ; XREF OUT: 0xFFF58F90:sub_FFF58F90
  FFF51CCD  EF13              mov.l   r1, r3
  FFF51CCF  90F9              mov.w   r1, 6[r7]
  FFF51CD1  6106              cmp     #0, r6
  FFF51CD3  2012              beq.b   loc_FFF51CE5  ; XREF OUT: 0xFFF51CE5:loc_FFF51CE5
  FFF51CD5  B8F1              movu.w  4[r7], r1
  FFF51CD7  3951FE            bsr.w   sub_FFF51B28  ; XREF OUT: 0xFFF51B28:sub_FFF51B28
  FFF51CDA  B8FB              movu.w  6[r7], r3
  FFF51CDC  9079              mov.w   r1, 2[r7]
  FFF51CDE  4713              cmp     r1, r3
  FFF51CE0  2A05              bgt.b   loc_FFF51CE5  ; XREF OUT: 0xFFF51CE5:loc_FFF51CE5
  FFF51CE2  3D7100            mov.w   #0, 2[r7]
loc_FFF51CE5:
  ; XREF IN: 0xFFF51CD3(Code_Near_Jump), 0xFFF51CE0(Code_Near_Jump)
  FFF51CE5  5975EC            movu.b  0ECh[r7], r5
  FFF51CE8  3D7700            mov.w   #0, 0Eh[r7]
  FFF51CEB  6115              cmp     #1, r5
  FFF51CED  2125              bne.b   loc_FFF51D12  ; XREF OUT: 0xFFF51D12:loc_FFF51D12
  FFF51CEF  6606              mov.l   #0, r6
loc_FFF51CF1:
  ; XREF IN: 0xFFF51D10(Code_Near_Jump)
  FFF51CF1  5F66              movu.w  r6, r6
  FFF51CF3  4736              cmp     r3, r6
  FFF51CF5  2847              bge.b   loc_FFF51D3C  ; XREF OUT: 0xFFF51D3C:loc_FFF51D3C
  FFF51CF7  B8F5              movu.w  4[r7], r5
  FFF51CF9  6602              mov.l   #0, r2
  FFF51CFB  4B65              add     r6, r5
  FFF51CFD  5F51              movu.w  r5, r1
  FFF51CFF  0520B4FF          bsr.a   sub_FFF4D11F  ; XREF OUT: 0xFFF4D11F:sub_FFF4D11F
  FFF51D03  B8FB              movu.w  6[r7], r3
  FFF51D05  6101              cmp     #0, r1
  FFF51D07  17                beq.s   loc_FFF51D0E  ; XREF OUT: 0xFFF51D0E:loc_FFF51D0E
  FFF51D08  B9FD              movu.w  0Eh[r7], r5
  FFF51D0A  6215              add     #1, r5
  FFF51D0C  91FD              mov.w   r5, 0Eh[r7]
loc_FFF51D0E:
  ; XREF IN: 0xFFF51D07(Code_Near_Jump)
  FFF51D0E  6216              add     #1, r6
  FFF51D10  2EE1              bra.b   loc_FFF51CF1  ; XREF OUT: 0xFFF51CF1:loc_FFF51CF1
loc_FFF51D12:
  ; XREF IN: 0xFFF51CED(Code_Near_Jump)
  FFF51D12  6125              cmp     #2, r5
  FFF51D14  15                beq.s   loc_FFF51D19  ; XREF OUT: 0xFFF51D19:loc_FFF51D19
  FFF51D15  6135              cmp     #3, r5
  FFF51D17  2123              bne.b   loc_FFF51D3A  ; XREF OUT: 0xFFF51D3A:loc_FFF51D3A
loc_FFF51D19:
  ; XREF IN: 0xFFF51D14(Code_Near_Jump)
  FFF51D19  6606              mov.l   #0, r6
loc_FFF51D1B:
  ; XREF IN: 0xFFF51D38(Code_Near_Jump)
  FFF51D1B  5F66              movu.w  r6, r6
  FFF51D1D  4736              cmp     r3, r6
  FFF51D1F  281D              bge.b   loc_FFF51D3C  ; XREF OUT: 0xFFF51D3C:loc_FFF51D3C
  FFF51D21  B8F5              movu.w  4[r7], r5
  FFF51D23  4B65              add     r6, r5
  FFF51D25  5F51              movu.w  r5, r1
  FFF51D27  055CB5FF          bsr.a   sub_FFF4D283  ; XREF OUT: 0xFFF4D283:sub_FFF4D283
  FFF51D2B  B8FB              movu.w  6[r7], r3
  FFF51D2D  6101              cmp     #0, r1
  FFF51D2F  17                beq.s   loc_FFF51D36  ; XREF OUT: 0xFFF51D36:loc_FFF51D36
  FFF51D30  B9FD              movu.w  0Eh[r7], r5
  FFF51D32  6215              add     #1, r5
  FFF51D34  91FD              mov.w   r5, 0Eh[r7]
loc_FFF51D36:
  ; XREF IN: 0xFFF51D2F(Code_Near_Jump)
  FFF51D36  6216              add     #1, r6
  FFF51D38  2EE3              bra.b   loc_FFF51D1B  ; XREF OUT: 0xFFF51D1B:loc_FFF51D1B
loc_FFF51D3A:
  ; XREF IN: 0xFFF51D17(Code_Near_Jump)
  FFF51D3A  91FB              mov.w   r3, 0Eh[r7]
loc_FFF51D3C:
  ; XREF IN: 0xFFF51CF5(Code_Near_Jump), 0xFFF51D1F(Code_Near_Jump)
  FFF51D3C  B87A              movu.w  2[r7], r2
  FFF51D3E  FB12680D0000      mov.l   #byte_D68, r1  ; XREF OUT: 0x00000D68:byte_D68
  FFF51D44  3964FE            bsr.w   sub_FFF51BA8  ; XREF OUT: 0xFFF51BA8:sub_FFF51BA8
  FFF51D47  6F67              popm    r6-r7
