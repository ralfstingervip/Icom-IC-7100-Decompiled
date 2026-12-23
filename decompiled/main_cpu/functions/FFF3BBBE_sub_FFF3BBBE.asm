; ============================================================================
; Function: sub_FFF3BBBE
; Address:  0xFFF3BBBE - 0xFFF3BBE4 (size=38 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF2BE53 (sub_FFF2BE53) [Code_Near_Call]
;   -> 0xFFF2BC7E (sub_FFF2BC7E) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3BBBE:
  ; XREF IN: 0xFFF86268(Data_Offset)
  FFF3BBBE  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF3BBC4  5C45              movu.w  [r4], r5
  FFF3BBC6  755579            cmp     #79h, r5 ; 'y'
  FFF3BBC9  15                beq.s   loc_FFF3BBCE  ; XREF OUT: 0xFFF3BBCE:loc_FFF3BBCE
  FFF3BBCA  75557A            cmp     #7Ah, r5 ; 'z'
  FFF3BBCD  1D                bne.s   loc_FFF3BBD2  ; XREF OUT: 0xFFF3BBD2:loc_FFF3BBD2
loc_FFF3BBCE:
  ; XREF IN: 0xFFF3BBC9(Code_Near_Jump)
  FFF3BBCE  058502FF          bsr.a   sub_FFF2BE53  ; XREF OUT: 0xFFF2BE53:sub_FFF2BE53
loc_FFF3BBD2:
  ; XREF IN: 0xFFF3BBCD(Code_Near_Jump)
  FFF3BBD2  FB5222D90000      mov.l   #byte_D922, r5  ; XREF OUT: 0x0000D922:byte_D922
  FFF3BBD8  5851              movu.b  [r5], r1
  FFF3BBDA  6602              mov.l   #0, r2
  FFF3BBDC  05A200FF          bsr.a   sub_FFF2BC7E  ; XREF OUT: 0xFFF2BC7E:sub_FFF2BC7E
  FFF3BBE0  040538FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
