; ============================================================================
; Function: sub_FFF4F9E4
; Address:  0xFFF4F9E4 - 0xFFF4FA11 (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF11CE7 (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF2F68A (sub_FFF2F639) [Code_Near_Call]
;   <- 0xFFF4D79C (sub_FFF4D765) [Code_Near_Call]
; ============================================================================

sub_FFF4F9E4:
  ; XREF IN: 0xFFF11CE7(Code_Near_Call), 0xFFF2F68A(Code_Near_Call), 0xFFF4D79C(Code_Near_Call)
  FFF4F9E4  FB423C3F0000      mov.l   #byte_3F3C, r4  ; XREF OUT: 0x00003F3C:byte_3F3C
  FFF4F9EA  5845              movu.b  [r4], r5
  FFF4F9EC  6105              cmp     #0, r5
  FFF4F9EE  201A              beq.b   loc_FFF4FA08  ; XREF OUT: 0xFFF4FA08:loc_FFF4FA08
  FFF4F9F0  6135              cmp     #3, r5
  FFF4F9F2  1A                bne.s   loc_FFF4F9FC  ; XREF OUT: 0xFFF4F9FC:loc_FFF4F9FC
  FFF4F9F3  754310            mov.l   #10h, r3
  FFF4F9F6  754220            mov.l   #20h, r2 ; ' '
  FFF4F9F9  7F88              sstr.b
  FFF4F9FB  02                rts
loc_FFF4F9FC:
  ; XREF IN: 0xFFF4F9F2(Code_Near_Jump)
  FFF4F9FC  FB22BDE80000      mov.l   #byte_E8BD, r2  ; XREF OUT: 0x0000E8BD:byte_E8BD
  FFF4FA02  754310            mov.l   #10h, r3
  FFF4FA05  7F8F              smovf
  FFF4FA07  02                rts
loc_FFF4FA08:
  ; XREF IN: 0xFFF4F9EE(Code_Near_Jump)
  FFF4FA08  754310            mov.l   #10h, r3
  FFF4FA0B  754220            mov.l   #20h, r2 ; ' '
  FFF4FA0E  7F88              sstr.b
  FFF4FA10  02                rts
