; ============================================================================
; Function: sub_25F30
; Address:  0x00025F30 - 0x00025F77 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0x00026205 (sub_261C8) [Code_Near_Call]
; ============================================================================

sub_25F30:
  ; XREF IN: 0x00026205(Code_Near_Call)
  00025F30  5066              psh     T2
  00025F32  A621              mov     *AR1, T2
  00025F34  226A              mov     T2, AR2
  00025F36  7AF3340A          mov     #-0CCCh << #16, AC0
  00025F3A  2F5A              || max T1, AR2
  00025F3C  26A6              sub     AR2, T2
  00025F3E  110700            || sftl AC0, #0
  00025F41  D30100            mpym    *AR0, AC0
  00025F44  27A5              || sub AR2, T1
  00025F46  7ACCCC0A          mov     #-3334h << #16, AC0
  00025F4A  5D49              || sfts AC0, T2, AC1
  00025F4C  100700            sftl    AC0, #0
  00025F4F  4345              || sub #4, T1
  00025F51  5800              mpy     T0, AC0
  00025F53  5C05              sfts    AC0, T1
  00025F55  2410              add     AC1, AC0
  00025F57  100910            mant    AC0, AC0
  00025F5A  245A              add     T1, AR2
  00025F5C  6480              bcc     loc_25F67, AC0 == #0  ; XREF OUT: 0x00025F67:loc_25F67
  00025F5E  76FFEFB8          mov     #-11h, AR3
  00025F62  12B4A0            cmp     AR3 < AR2, TC1
  00025F65  6464              bcc     loc_25F6F, TC1  ; XREF OUT: 0x00025F6F:loc_25F6F
loc_25F67:
  ; XREF IN: 0x00025F5C(Code_Near_Jump)
  00025F67  76FFEFA8          mov     #-11h, AR2
  00025F6B  7A7FFF0A          mov     #7FFFh << #16, AC0
loc_25F6F:
  ; XREF IN: 0x00025F65(Code_Near_Jump)
  00025F6F  BC01              mov     hi(AC0), *AR0
  00025F71  CA21              mov     AR2, *AR1
  00025F73  5062              pop     T2
  00025F75  4804              ret
