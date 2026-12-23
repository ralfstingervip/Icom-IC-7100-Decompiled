; ============================================================================
; Function: sub_FFF7254A
; Address:  0xFFF7254A - 0xFFF725A8 (size=94 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF72DE4 (sub_FFF72CBC) [Code_Near_Call]
; Callees (9):
;   -> 0xFFF72526 (sub_FFF72526) [Code_Near_Call]
;   -> 0xFFF7788A (sub_FFF7788A) [Code_Near_Call]
;   -> 0xFFF7A5B1 (sub_FFF7A5B1) [Code_Near_Call]
;   -> 0xFFF7741B (sub_FFF7741B) [Code_Near_Call]
;   -> 0xFFF7742C (sub_FFF7742C) [Code_Near_Call]
;   -> 0xFFF773E7 (sub_FFF773E7) [Code_Near_Call]
;   -> 0xFFF745AD (sub_FFF745AD) [Code_Near_Call]
;   -> 0xFFF77464 (sub_FFF77464) [Code_Near_Call]
;   -> 0xFFF77628 (sub_FFF77628) [Code_Near_Call]
; ============================================================================

sub_FFF7254A:
  ; XREF IN: 0xFFF72DE4(Code_Near_Call)
  FFF7254A  6E68              pushm   r6-r8
  FFF7254C  ED180E            mov.l   38h[r1], r8
  FFF7254F  EF26              mov.l   r2, r6
  FFF72551  EF17              mov.l   r1, r7
  FFF72553  EF81              mov.l   r8, r1
  FFF72555  39D1FF            bsr.w   sub_FFF72526  ; XREF OUT: 0xFFF72526:sub_FFF72526
  FFF72558  EF71              mov.l   r7, r1
  FFF7255A  EF62              mov.l   r6, r2
  FFF7255C  052E5300          bsr.a   sub_FFF7788A  ; XREF OUT: 0xFFF7788A:sub_FFF7788A
  FFF72560  71711C            add     #1Ch, r7, r1
  FFF72563  054E8000          bsr.a   sub_FFF7A5B1  ; XREF OUT: 0xFFF7A5B1:sub_FFF7A5B1
  FFF72567  E5770708          mov.l   1Ch[r7], 20h[r7]
  FFF7256B  B87D              movu.w  2[r7], r5
  FFF7256D  EF71              mov.l   r7, r1
  FFF7256F  65E5              or      #0Eh, r5
  FFF72571  907D              mov.w   r5, 2[r7]
  FFF72573  05A84E00          bsr.a   sub_FFF7741B  ; XREF OUT: 0xFFF7741B:sub_FFF7741B
  FFF72577  ED8202            mov.l   8[r8], r2
  FFF7257A  AB79              mov.l   34h[r7], r1
  FFF7257C  05B04E00          bsr.a   sub_FFF7742C  ; XREF OUT: 0xFFF7742C:sub_FFF7742C
  FFF72580  EF16              mov.l   r1, r6
  FFF72582  EF71              mov.l   r7, r1
  FFF72584  05634E00          bsr.a   sub_FFF773E7  ; XREF OUT: 0xFFF773E7:sub_FFF773E7
  FFF72588  6602              mov.l   #0, r2
  FFF7258A  EF71              mov.l   r7, r1
  FFF7258C  392120            bsr.w   sub_FFF745AD  ; XREF OUT: 0xFFF745AD:sub_FFF745AD
  FFF7258F  EF18              mov.l   r1, r8
  FFF72591  6106              cmp     #0, r6
  FFF72593  18                bne.s   loc_FFF7259B  ; XREF OUT: 0xFFF7259B:loc_FFF7259B
  FFF72594  AB79              mov.l   34h[r7], r1
  FFF72596  05CE4E00          bsr.a   sub_FFF77464  ; XREF OUT: 0xFFF77464:sub_FFF77464
  FFF7259A  09                bra.s   loc_FFF725A3  ; XREF OUT: 0xFFF725A3:loc_FFF725A3
loc_FFF7259B:
  ; XREF IN: 0xFFF72593(Code_Near_Jump)
  FFF7259B  6622              mov.l   #2, r2
  FFF7259D  EF61              mov.l   r6, r1
  FFF7259F  05895000          bsr.a   sub_FFF77628  ; XREF OUT: 0xFFF77628:sub_FFF77628
loc_FFF725A3:
  ; XREF IN: 0xFFF7259A(Code_Near_Jump)
  FFF725A3  EF81              mov.l   r8, r1
  FFF725A5  3F6803            rtsd    #0Ch, r6-r8
