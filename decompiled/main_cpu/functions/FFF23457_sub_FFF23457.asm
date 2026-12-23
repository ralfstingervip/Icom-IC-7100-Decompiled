; ============================================================================
; Function: sub_FFF23457
; Address:  0xFFF23457 - 0xFFF23499 (size=66 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
; ============================================================================

sub_FFF23457:
  ; XREF IN: 0xFFF23432(Data_Offset)
  FFF23457  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2345D  F54732            btst    #7, 32h[r4].b
  FFF23460  2013              beq.b   loc_FFF23473  ; XREF OUT: 0xFFF23473:loc_FFF23473
  FFF23462  594532            movu.b  32h[r4], r5
  FFF23465  FDD954            shll    #19h, r5, r4
  FFF23468  69C4              shlr    #1Ch, r4
  FFF2346A  6434              and     #3, r4
  FFF2346C  6124              cmp     #2, r4
  FFF2346E  1D                bne.s   loc_FFF23473  ; XREF OUT: 0xFFF23473:loc_FFF23473
  FFF2346F  051C6D01          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF23473:
  ; XREF IN: 0xFFF23460(Code_Near_Jump), 0xFFF2346E(Code_Near_Jump)
  FFF23473  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF23479  B94D              movu.w  0Ah[r4], r5
  FFF2347B  755516            cmp     #16h, r5
  FFF2347E  17                beq.s   loc_FFF23485  ; XREF OUT: 0xFFF23485:loc_FFF23485
  FFF2347F  6601              mov.l   #0, r1
  FFF23481  6195              cmp     #9, r5
  FFF23483  2115              bne.b   loc_FFF23498  ; XREF OUT: 0xFFF23498:loc_FFF23498
loc_FFF23485:
  ; XREF IN: 0xFFF2347E(Code_Near_Jump)
  FFF23485  6603              mov.l   #0, r3
  FFF23487  FB225EB0F2FF      mov.l   #sub_FFF2B05E, r2  ; XREF OUT: 0xFFF2B05E:sub_FFF2B05E
  FFF2348D  EF34              mov.l   r3, r4
  FFF2348F  75414B            mov.l   #4Bh, r1 ; 'K'
  FFF23492  05DBDAFE          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF23496  6641              mov.l   #4, r1
loc_FFF23498:
  ; XREF IN: 0xFFF23483(Code_Near_Jump)
  FFF23498  02                rts
