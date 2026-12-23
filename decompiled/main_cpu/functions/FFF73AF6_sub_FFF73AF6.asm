; ============================================================================
; Function: sub_FFF73AF6
; Address:  0xFFF73AF6 - 0xFFF73B60 (size=106 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF73BB6 (sub_FFF73B60) [Code_Near_Call]
;   <- 0xFFF73C18 (sub_FFF73B60) [Code_Near_Call]
;   <- 0xFFF73C7F (sub_FFF73C46) [Code_Near_Call]
;   <- 0xFFF73CF1 (sub_FFF73C46) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7A5BE (sub_FFF7A5BE) [Code_Near_Call]
; ============================================================================

sub_FFF73AF6:
  ; XREF IN: 0xFFF73BB6(Code_Near_Call), 0xFFF73C18(Code_Near_Call), 0xFFF73C7F(Code_Near_Call), 0xFFF73CF1(Code_Near_Call)
  FFF73AF6  6E6A              pushm   r6-r10
  FFF73AF8  EF4A              mov.l   r4, r10
  FFF73AFA  EF37              mov.l   r3, r7
  FFF73AFC  EF28              mov.l   r2, r8
  FFF73AFE  EF16              mov.l   r1, r6
  FFF73B00  05BE6A00          bsr.a   sub_FFF7A5BE  ; XREF OUT: 0xFFF7A5BE:sub_FFF7A5BE
  FFF73B04  EF19              mov.l   r1, r9
  FFF73B06  6111              cmp     #1, r1
  FFF73B08  2132              bne.b   loc_FFF73B3A  ; XREF OUT: 0xFFF73B3A:loc_FFF73B3A
  FFF73B0A  5864              movu.b  [r6], r4
  FFF73B0C  755461            cmp     #61h, r4 ; 'a'
  FFF73B0F  2911              blt.b   loc_FFF73B20  ; XREF OUT: 0xFFF73B20:loc_FFF73B20
  FFF73B11  75547A            cmp     #7Ah, r4 ; 'z'
  FFF73B14  2A0C              bgt.b   loc_FFF73B20  ; XREF OUT: 0xFFF73B20:loc_FFF73B20
  FFF73B16  7145E0            add     #-20h, r4, r5
  FFF73B19  C385              mov.b   r5, [r8]
  FFF73B1B  F1A003            bset    #0, 3[r10].b
  FFF73B1E  2E3D              bra.b   loc_FFF73B5B  ; XREF OUT: 0xFFF73B5B:loc_FFF73B5B
loc_FFF73B20:
  ; XREF IN: 0xFFF73B0F(Code_Near_Jump), 0xFFF73B14(Code_Near_Jump)
  FFF73B20  755480            cmp     #-80h, r4
  FFF73B23  2813              bge.b   loc_FFF73B36  ; XREF OUT: 0xFFF73B36:loc_FFF73B36
  FFF73B25  FB32D72B0100      mov.l   #byte_12BD7, r3  ; XREF OUT: 0x00012BD7:byte_12BD7
  FFF73B2B  FEC435            movu.b  [r4, r3], r5
  FFF73B2E  7C05              btst    #0, r5
  FFF73B30  1E                bne.s   loc_FFF73B36  ; XREF OUT: 0xFFF73B36:loc_FFF73B36
  FFF73B31  F8845F            mov.b   #5Fh, [r8] ; '_'
  FFF73B34  2E1D              bra.b   loc_FFF73B51  ; XREF OUT: 0xFFF73B51:loc_FFF73B51
loc_FFF73B36:
  ; XREF IN: 0xFFF73B23(Code_Near_Jump), 0xFFF73B30(Code_Near_Jump)
  FFF73B36  C384              mov.b   r4, [r8]
  FFF73B38  2E23              bra.b   loc_FFF73B5B  ; XREF OUT: 0xFFF73B5B:loc_FFF73B5B
loc_FFF73B3A:
  ; XREF IN: 0xFFF73B08(Code_Near_Jump)
  FFF73B3A  6119              cmp     #1, r9
  FFF73B3C  2B1F              ble.b   loc_FFF73B5B  ; XREF OUT: 0xFFF73B5B:loc_FFF73B5B
  FFF73B3E  FF2589            add     r8, r9, r5
  FFF73B41  EF93              mov.l   r9, r3
  FFF73B43  4775              cmp     r7, r5
  FFF73B45  2510              bleu.b  loc_FFF73B55  ; XREF OUT: 0xFFF73B55:loc_FFF73B55
  FFF73B47  FF0387            sub     r8, r7, r3
  FFF73B4A  EF81              mov.l   r8, r1
  FFF73B4C  75425F            mov.l   #5Fh, r2 ; '_'
  FFF73B4F  7F88              sstr.b
loc_FFF73B51:
  ; XREF IN: 0xFFF73B34(Code_Near_Jump)
  FFF73B51  F1A103            bset    #1, 3[r10].b
  FFF73B54  0F                bra.s   loc_FFF73B5B  ; XREF OUT: 0xFFF73B5B:loc_FFF73B5B
loc_FFF73B55:
  ; XREF IN: 0xFFF73B45(Code_Near_Jump)
  FFF73B55  EF62              mov.l   r6, r2
  FFF73B57  EF81              mov.l   r8, r1
  FFF73B59  7F8F              smovf
loc_FFF73B5B:
  ; XREF IN: 0xFFF73B1E(Code_Near_Jump), 0xFFF73B38(Code_Near_Jump), 0xFFF73B3C(Code_Near_Jump), 0xFFF73B54(Code_Near_Jump)
  FFF73B5B  EF91              mov.l   r9, r1
  FFF73B5D  3F6A05            rtsd    #14h, r6-r10
