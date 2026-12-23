; ============================================================================
; Function: sub_FFF5534F
; Address:  0xFFF5534F - 0xFFF5537F (size=48 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF55329 (sub_FFF55329) [Code_Near_Call]
;   -> 0xFFF5B49D (sub_FFF5B49D) [Code_Near_Call]
; ============================================================================

sub_FFF5534F:
  ; XREF IN: 0xFFF55382(Data_Offset)
  FFF5534F  6E67              pushm   r6-r7
  FFF55351  EF27              mov.l   r2, r7
  FFF55353  EF16              mov.l   r1, r6
  FFF55355  39D4FF            bsr.w   sub_FFF55329  ; XREF OUT: 0xFFF55329:sub_FFF55329
  FFF55358  FB5220F20000      mov.l   #byte_F220, r5  ; XREF OUT: 0x0000F220:byte_F220
  FFF5535E  6C41              shll    #4, r1
  FFF55360  4B51              add     r5, r1
  FFF55362  754310            mov.l   #10h, r3
  FFF55365  EF62              mov.l   r6, r2
  FFF55367  7F8F              smovf
  FFF55369  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF5536F  B049              movu.b  1[r4], r1
  FFF55371  EF62              mov.l   r6, r2
  FFF55373  052A6100          bsr.a   sub_FFF5B49D  ; XREF OUT: 0xFFF5B49D:sub_FFF5B49D
  FFF55377  F87404            mov.b   #4, [r7]
  FFF5537A  6611              mov.l   #1, r1
  FFF5537C  3F6702            rtsd    #8, r6-r7
