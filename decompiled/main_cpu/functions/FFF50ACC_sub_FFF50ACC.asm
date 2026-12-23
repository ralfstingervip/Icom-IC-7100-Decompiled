; ============================================================================
; Function: sub_FFF50ACC
; Address:  0xFFF50ACC - 0xFFF50B24 (size=88 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF34613 (sub_FFF34613) [Code_Near_Call]
;   <- 0xFFF38AE0 (sub_FFF38AE0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF50A76 (sub_FFF50A76) [Code_Near_Call]
;   -> 0xFFF512D3 (sub_FFF512D3) [Code_Near_Call]
;   -> 0xFFF4F71E (sub_FFF4F71E) [Code_Near_Call]
; ============================================================================

sub_FFF50ACC:
  ; XREF IN: 0xFFF34613(Code_Near_Call), 0xFFF38AE0(Code_Near_Call)
  FFF50ACC  6E67              pushm   r6-r7
  FFF50ACE  EF17              mov.l   r1, r7
  FFF50AD0  39A6FF            bsr.w   sub_FFF50A76  ; XREF OUT: 0xFFF50A76:sub_FFF50A76
  FFF50AD3  6606              mov.l   #0, r6
  FFF50AD5  6101              cmp     #0, r1
  FFF50AD7  2010              beq.b   loc_FFF50AE7  ; XREF OUT: 0xFFF50AE7:loc_FFF50AE7
  FFF50AD9  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50ADF  F8440A            mov.b   #0Ah, [r4]
  FFF50AE2  F87401            mov.b   #1, [r7]
  FFF50AE5  2E3A              bra.b   loc_FFF50B1F  ; XREF OUT: 0xFFF50B1F:loc_FFF50B1F
loc_FFF50AE7:
  ; XREF IN: 0xFFF50AD7(Code_Near_Jump)
  FFF50AE7  6601              mov.l   #0, r1
  FFF50AE9  39EA07            bsr.w   sub_FFF512D3  ; XREF OUT: 0xFFF512D3:sub_FFF512D3
  FFF50AEC  6101              cmp     #0, r1
  FFF50AEE  2012              beq.b   loc_FFF50B00  ; XREF OUT: 0xFFF50B00:loc_FFF50B00
  FFF50AF0  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50AF6  F8440D            mov.b   #0Dh, [r4]
  FFF50AF9  F87402            mov.b   #2, [r7]
  FFF50AFC  6616              mov.l   #1, r6
  FFF50AFE  2E21              bra.b   loc_FFF50B1F  ; XREF OUT: 0xFFF50B1F:loc_FFF50B1F
loc_FFF50B00:
  ; XREF IN: 0xFFF50AEE(Code_Near_Jump)
  FFF50B00  FB12920D0000      mov.l   #byte_D92, r1  ; XREF OUT: 0x00000D92:byte_D92
  FFF50B06  0518ECFF          bsr.a   sub_FFF4F71E  ; XREF OUT: 0xFFF4F71E:sub_FFF4F71E
  FFF50B0A  FB42ECEA0000      mov.l   #byte_EAEC, r4  ; XREF OUT: 0x0000EAEC:byte_EAEC
  FFF50B10  F84402            mov.b   #2, [r4]
  FFF50B13  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF50B19  F87400            mov.b   #0, [r7]
  FFF50B1C  F84400            mov.b   #0, [r4]
loc_FFF50B1F:
  ; XREF IN: 0xFFF50AE5(Code_Near_Jump), 0xFFF50AFE(Code_Near_Jump)
  FFF50B1F  EF61              mov.l   r6, r1
  FFF50B21  3F6702            rtsd    #8, r6-r7
