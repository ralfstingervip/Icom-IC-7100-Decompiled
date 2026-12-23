; ============================================================================
; Function: sub_FFF40639
; Address:  0xFFF40639 - 0xFFF4068F (size=86 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD43 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF407ED (sub_FFF407ED) [Code_Near_Call]
; ============================================================================

sub_FFF40639:
  ; XREF IN: 0xFFF1BD43(Code_Near_Call)
  FFF40639  05B40100          bsr.a   sub_FFF407ED  ; XREF OUT: 0xFFF407ED:sub_FFF407ED
  FFF4063D  FB2E008108        mov.l   #byte_88100, r2  ; XREF OUT: 0x00088100:byte_88100
  FFF40642  6605              mov.l   #0, r5
  FFF40644  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF40649  F9245009          mov.b   #9, 50h[r2]
  FFF4064D  C72551            mov.b   r5, 51h[r2]
  FFF40650  C72552            mov.b   r5, 52h[r2]
  FFF40653  F9245443          mov.b   #43h, 54h[r2] ; 'C'
  FFF40657  D7252B            mov.w   r5, 56h[r2]
  FFF4065A  F9292CFF00        mov.w   #0FFh, 58h[r2]
  FFF4065F  F12C01            bclr    #4, 1[r2].b
  FFF40662  F1387F            bclr    #0, 7Fh[r3].b
  FFF40665  5A345403          movu.b  354h[r3], r4
  FFF40669  7624F800          and     #0F8h, r4
  FFF4066D  6534              or      #3, r4
  FFF4066F  CB345403          mov.b   r4, 354h[r3]
  FFF40673  F23F0F02          bclr    #7, 20Fh[r3].b
  FFF40677  F13880            bclr    #0, 80h[r3].b
  FFF4067A  5A345403          movu.b  354h[r3], r4
  FFF4067E  7624F800          and     #0F8h, r4
  FFF40682  6534              or      #3, r4
  FFF40684  CB345403          mov.b   r4, 354h[r3]
  FFF40688  F2381002          bclr    #0, 210h[r3].b
  FFF4068C  F024              bset    #4, [r2].b
  FFF4068E  02                rts
