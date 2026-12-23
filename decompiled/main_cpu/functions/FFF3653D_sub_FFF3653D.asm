; ============================================================================
; Function: sub_FFF3653D
; Address:  0xFFF3653D - 0xFFF36573 (size=54 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF36347 (sub_FFF362FF) [Code_Near_Call]
;   <- 0xFFF363EE (sub_FFF363A5) [Code_Near_Call]
;   <- 0xFFF41AA9 (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF024D5 (sub_FFF024D5) [Code_Near_Call]
; ============================================================================

sub_FFF3653D:
  ; XREF IN: 0xFFF36347(Code_Near_Call), 0xFFF363EE(Code_Near_Call), 0xFFF41AA9(Code_Near_Call)
  FFF3653D  7EA6              push.l  r6
  FFF3653F  FB6294070000      mov.l   #byte_794, r6  ; XREF OUT: 0x00000794:byte_794
  FFF36545  A069              mov.l   r1, 4[r6]
  FFF36547  6901              shlr    #10h, r1
  FFF36549  5B11              movu.b  r1, r1
  FFF3654B  058ABFFC          bsr.a   sub_FFF024D5  ; XREF OUT: 0xFFF024D5:sub_FFF024D5
  FFF3654F  A86D              mov.l   4[r6], r5
  FFF36551  6885              shlr    #8, r5
  FFF36553  5B51              movu.b  r5, r1
  FFF36555  0580BFFC          bsr.a   sub_FFF024D5  ; XREF OUT: 0xFFF024D5:sub_FFF024D5
  FFF36559  B1E9              movu.b  7[r6], r1
  FFF3655B  057ABFFC          bsr.a   sub_FFF024D5  ; XREF OUT: 0xFFF024D5:sub_FFF024D5
  FFF3655F  FB5E10C008        mov.l   #byte_8C010, r5  ; XREF OUT: 0x0008C010:byte_8C010
  FFF36564  F15320            bset    #3, 20h[r5].b
  FFF36567  03                nop
  FFF36568  03                nop
  FFF36569  03                nop
  FFF3656A  03                nop
  FFF3656B  03                nop
  FFF3656C  03                nop
  FFF3656D  F15B20            bclr    #3, 20h[r5].b
  FFF36570  3F6601            rtsd    #4, r6-r6
