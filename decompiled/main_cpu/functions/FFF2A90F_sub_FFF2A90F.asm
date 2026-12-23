; ============================================================================
; Function: sub_FFF2A90F
; Address:  0xFFF2A90F - 0xFFF2A950 (size=65 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2A979 (sub_FFF2A950) [Code_Near_Call]
;   <- 0xFFF2A9B7 (sub_FFF2A98E) [Code_Near_Call]
;   <- 0xFFF38C8F (sub_FFF38C7F) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF2AF18 (sub_FFF2AF18) [Code_Near_Call]
;   -> 0xFFF3C566 (sub_FFF3C566) [Code_Near_Call]
;   -> 0xFFF3C582 (sub_FFF3C582) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
;   -> 0xFFF2ADFE (sub_FFF2ADFE) [Code_Near_Call]
;   -> 0xFFF3EF15 (sub_FFF3EF15) [Code_Near_Call]
;   -> 0xFFF6626B (sub_FFF6626B) [Code_Near_Call]
;   -> 0xFFF6F173 (sub_FFF6F173) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
; ============================================================================

sub_FFF2A90F:
  ; XREF IN: 0xFFF2A979(Code_Near_Call), 0xFFF2A9B7(Code_Near_Call), 0xFFF38C8F(Code_Near_Call)
  FFF2A90F  7EA6              push.l  r6
  FFF2A911  5B16              movu.b  r1, r6
  FFF2A913  EF61              mov.l   r6, r1
  FFF2A915  390306            bsr.w   sub_FFF2AF18  ; XREF OUT: 0xFFF2AF18:sub_FFF2AF18
  FFF2A918  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A91E  F5564A            btst    #6, 4Ah[r5].b
  FFF2A921  202C              beq.b   loc_FFF2A94D  ; XREF OUT: 0xFFF2A94D:loc_FFF2A94D
  FFF2A923  45564B            cmp     4Bh[r5], r6
  FFF2A926  2127              bne.b   loc_FFF2A94D  ; XREF OUT: 0xFFF2A94D:loc_FFF2A94D
  FFF2A928  053E1C01          bsr.a   sub_FFF3C566  ; XREF OUT: 0xFFF3C566:sub_FFF3C566
  FFF2A92C  05561C01          bsr.a   sub_FFF3C582  ; XREF OUT: 0xFFF3C582:sub_FFF3C582
  FFF2A930  05781C01          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
  FFF2A934  EF61              mov.l   r6, r1
  FFF2A936  39C804            bsr.w   sub_FFF2ADFE  ; XREF OUT: 0xFFF2ADFE:sub_FFF2ADFE
  FFF2A939  05DC4501          bsr.a   sub_FFF3EF15  ; XREF OUT: 0xFFF3EF15:sub_FFF3EF15
  FFF2A93D  052EB903          bsr.a   sub_FFF6626B  ; XREF OUT: 0xFFF6626B:sub_FFF6626B
  FFF2A941  05324804          bsr.a   sub_FFF6F173  ; XREF OUT: 0xFFF6F173:sub_FFF6F173
  FFF2A945  05B1DF03          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF2A949  056097FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
loc_FFF2A94D:
  ; XREF IN: 0xFFF2A921(Code_Near_Jump), 0xFFF2A926(Code_Near_Jump)
  FFF2A94D  3F6601            rtsd    #4, r6-r6
