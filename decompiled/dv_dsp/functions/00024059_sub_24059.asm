; ============================================================================
; Function: sub_24059
; Address:  0x00024059 - 0x0002408C (size=51 bytes, chunks=1)
; Callers (7):
;   <- 0x00024093 (sub_2408C) [Code_Near_Call]
;   <- 0x000260C8 (sub_26048) [Code_Near_Call]
;   <- 0x000260E0 (sub_26048) [Code_Near_Call]
;   <- 0x0002618F (sub_2613C) [Code_Near_Call]
;   <- 0x000264A4 (sub_263DC) [Code_Near_Call]
;   <- 0x00029049 (sub_28FF2) [Code_Near_Call]
;   <- 0x0002905F (sub_28FF2) [Code_Near_Call]
; ============================================================================

sub_24059:
  ; XREF IN: 0x00024093(Code_Near_Call), 0x000260C8(Code_Near_Call), 0x000260E0(Code_Near_Call), 0x0002618F(Code_Near_Call), 0x000264A4(Code_Near_Call), 0x00029049(Code_Near_Call), 0x0002905F(Code_Near_Call)
  00024059  020000            retcc   AC0 == #0
  0002405C  3D05              || mov #0, T1
  0002405E  EC31BE00C64E      amar    *(#word_18C9C), XAR3  ; XREF OUT: 0x00018C9C:word_18C9C
  00024064  4663              bset    FRCT
  00024066  100910            mant    AC0, AC0
  00024069  9F90              xccpart AC0 != #0
  0002406B  D36350            mpymr   *AR3+, AC0, AC1
  0002406E  8D0196            add     *AR0, T1, AR1
  00024071  DE9554            || add *AR3+ << #16, AC1
  00024074  B163              mov     *AR3+ << #16, AC1
  00024076  4515              || mov hi(AC1), T1
  00024078  EC0098            btst    @0, AR1, TC1
  0002407B  5817              macr    AC0, T1, AC1, AC0
  0002407D  4119              || add #1, AR1
  0002407F  D36140            mpymr   *AR3, AC0
  00024082  9EE4              xccpart TC1
  00024084  4449              sfts    AR1, #-1
  00024086  4662              bclr    FRCT
  00024088  C901              mov     AR1, *AR0
  0002408A  4904              || ret
