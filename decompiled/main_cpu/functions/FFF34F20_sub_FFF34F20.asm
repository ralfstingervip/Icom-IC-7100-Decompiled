; ============================================================================
; Function: sub_FFF34F20
; Address:  0xFFF34F20 - 0xFFF34F69 (size=73 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF08464 (sub_FFF0845C) [Code_Near_Call]
;   <- 0xFFF4347F (sub_FFF43463) [Code_Near_Jump]
;   <- 0xFFF44479 (sub_FFF4440A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
; ============================================================================

sub_FFF34F20:
  ; XREF IN: 0xFFF08464(Code_Near_Call), 0xFFF4347F(Code_Near_Jump), 0xFFF44479(Code_Near_Call)
  FFF34F20  FB52BED50000      mov.l   #byte_D5BE, r5  ; XREF OUT: 0x0000D5BE:byte_D5BE
  FFF34F26  5854              movu.b  [r5], r4
  FFF34F28  6601              mov.l   #0, r1
  FFF34F2A  755455            cmp     #55h, r4 ; 'U'
  FFF34F2D  2910              blt.b   loc_FFF34F3D  ; XREF OUT: 0xFFF34F3D:loc_FFF34F3D
  FFF34F2F  7145AB            add     #-55h, r4, r5
  FFF34F32  5B51              movu.b  r5, r1
  FFF34F34  7611FF03          mul     #3FFh, r1
  FFF34F38  FD7891AA00        divu    #0AAh, r1
loc_FFF34F3D:
  ; XREF IN: 0xFFF34F2D(Code_Near_Jump)
  FFF34F3D  FB4238340000      mov.l   #byte_3438, r4  ; XREF OUT: 0x00003438:byte_3438
  FFF34F43  D341              mov.w   r1, [r4]
  FFF34F45  FB32E4CAF8FF      mov.l   #unk_FFF8CAE4, r3  ; XREF OUT: 0xFFF8CAE4:unk_FFF8CAE4
  FFF34F4B  FB22C4CAF8FF      mov.l   #unk_FFF8CAC4, r2  ; XREF OUT: 0xFFF8CAC4:unk_FFF8CAC4
  FFF34F51  754410            mov.l   #10h, r4
  FFF34F54  5F11              movu.w  r1, r1
  FFF34F56  05445CFE          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF34F5A  5B11              movu.b  r1, r1
  FFF34F5C  FD745120          min     #20h, r1 ; ' '
  FFF34F60  FB5293B10000      mov.l   #byte_B193, r5  ; XREF OUT: 0x0000B193:byte_B193
  FFF34F66  C351              mov.b   r1, [r5]
  FFF34F68  02                rts
